"""Tests for update_casks.py. Run with: python3 -m unittest discover scripts"""

from __future__ import annotations

import tempfile
import unittest
from pathlib import Path
from unittest import mock

import update_casks

DMG_DIGEST = "a" * 64
ARM_DIGEST = "b" * 64
OLD_DIGEST = "c" * 64
DOWNLOAD = "https://github.com/vsevolodbazhan/qrow/releases/download"


def release(version: str, *, checksums: bool = True) -> dict:
    names = [f"Qrow-{version}.dmg", f"Qrow-{version}-arm64.dmg"]
    if checksums:
        names.append("SHA256SUMS")
    return {
        "tag_name": f"v{version}",
        "assets": [
            {"name": name, "browser_download_url": f"{DOWNLOAD}/v{version}/{name}"}
            for name in names
        ],
    }


def checksums(version: str) -> str:
    return (
        f"{ARM_DIGEST}  ./Qrow-{version}-arm64.dmg\n"
        f"{DMG_DIGEST}  ./Qrow-{version}.dmg\n"
    )


class ChecksumFromTest(unittest.TestCase):
    def test_reads_entry_with_dot_slash_prefix(self) -> None:
        self.assertEqual(update_casks.checksum_from(checksums("1.0.0"), "Qrow-1.0.0.dmg"), DMG_DIGEST)

    def test_reads_entry_in_binary_mode(self) -> None:
        listing = f"{DMG_DIGEST} *Qrow-1.0.0.dmg\n"
        self.assertEqual(update_casks.checksum_from(listing, "Qrow-1.0.0.dmg"), DMG_DIGEST)

    def test_does_not_match_a_suffixed_file(self) -> None:
        listing = f"{ARM_DIGEST}  ./Qrow-1.0.0-arm64.dmg\n"
        with self.assertRaisesRegex(RuntimeError, "found 0"):
            update_casks.checksum_from(listing, "Qrow-1.0.0.dmg")

    def test_rejects_an_invalid_checksum(self) -> None:
        with self.assertRaisesRegex(RuntimeError, "invalid checksum"):
            update_casks.checksum_from("xyz  ./Qrow-1.0.0.dmg\n", "Qrow-1.0.0.dmg")

    def test_rejects_duplicate_entries(self) -> None:
        listing = f"{DMG_DIGEST}  ./Qrow-1.0.0.dmg\n{OLD_DIGEST}  Qrow-1.0.0.dmg\n"
        with self.assertRaisesRegex(RuntimeError, "found 2"):
            update_casks.checksum_from(listing, "Qrow-1.0.0.dmg")


class UpdateCaskTest(unittest.TestCase):
    def setUp(self) -> None:
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.casks = Path(directory.name)
        patcher = mock.patch.object(update_casks, "CASKS", self.casks)
        patcher.start()
        self.addCleanup(patcher.stop)
        self.downloads: list[str] = []

    def fake_download(self, url: str) -> str:
        self.downloads.append(url)
        if url.endswith(".dmg"):
            self.fail(f"downloaded a DMG: {url}")
        version = url.split("/")[-2][1:]
        return checksums(version)

    def update(self, token: str, value: dict) -> bool:
        with mock.patch.object(update_casks, "download_text", side_effect=self.fake_download):
            return update_casks.update_cask(token, value)

    def test_new_release_reads_checksums_file_only(self) -> None:
        self.assertTrue(self.update("qrow", release("1.0.0")))
        self.assertEqual(self.downloads, [f"{DOWNLOAD}/v1.0.0/SHA256SUMS"])
        content = (self.casks / "qrow.rb").read_text()
        self.assertIn('version "1.0.0"', content)
        self.assertIn(f'sha256 "{DMG_DIGEST}"', content)

    def test_current_cask_downloads_nothing(self) -> None:
        (self.casks / "qrow.rb").write_text(update_casks.cask("qrow", "1.0.0", OLD_DIGEST))
        self.assertFalse(self.update("qrow", release("1.0.0")))
        self.assertEqual(self.downloads, [])
        self.assertIn(f'sha256 "{OLD_DIGEST}"', (self.casks / "qrow.rb").read_text())

    def test_current_cask_gets_template_changes_without_downloads(self) -> None:
        stale = update_casks.cask("qrow", "1.0.0", OLD_DIGEST).replace("Desktop SQL client", "Old text")
        (self.casks / "qrow.rb").write_text(stale)
        self.assertTrue(self.update("qrow", release("1.0.0")))
        self.assertEqual(self.downloads, [])
        self.assertEqual((self.casks / "qrow.rb").read_text(), update_casks.cask("qrow", "1.0.0", OLD_DIGEST))

    def test_older_cask_is_updated(self) -> None:
        (self.casks / "qrow@nightly.rb").write_text(update_casks.cask("qrow@nightly", "0.9.0", OLD_DIGEST))
        self.assertTrue(self.update("qrow@nightly", release("1.0.0-nightly.1")))
        content = (self.casks / "qrow@nightly.rb").read_text()
        self.assertIn('version "1.0.0-nightly.1"', content)
        self.assertIn(f'sha256 "{DMG_DIGEST}"', content)

    def test_release_without_checksums_file_fails(self) -> None:
        with self.assertRaisesRegex(RuntimeError, "Expected one SHA256SUMS asset"):
            self.update("qrow", release("1.0.0", checksums=False))
        self.assertFalse((self.casks / "qrow.rb").exists())


if __name__ == "__main__":
    unittest.main()
