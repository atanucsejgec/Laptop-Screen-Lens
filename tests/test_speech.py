"""Run with:  python3 -m unittest discover tests"""
import importlib.machinery
import importlib.util
import os
import sys
import unittest

sys.dont_write_bytecode = True
PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'bin', 'screen-lens')
loader = importlib.machinery.SourceFileLoader('screen_lens', PATH)
lens = importlib.util.module_from_spec(importlib.util.spec_from_loader('screen_lens', loader))
loader.exec_module(lens)


class VoiceTest(unittest.TestCase):
    def test_voice_follows_script(self):
        self.assertEqual(lens.voice_for('Hello world 123'), 'en-IN-NeerjaNeural')
        self.assertEqual(lens.voice_for('আমি বাংলায় কথা বলি'), 'bn-IN-TanishaaNeural')
        self.assertEqual(lens.voice_for('मैं हिंदी बोलता हूँ'), 'hi-IN-SwaraNeural')

    def test_no_letters_uses_english(self):
        self.assertEqual(lens.voice_for('42'), 'en-IN-NeerjaNeural')

    def test_mixed_text_uses_the_voice_that_can_read_both(self):
        self.assertEqual(lens.voice_for('Open Settings এবং ভাষা বদলান'), 'bn-IN-TanishaaNeural')

    def test_stray_ocr_letter_is_ignored(self):
        self.assertEqual(lens.voice_for('This is a long English sentence ক'), 'en-IN-NeerjaNeural')


class SpeechTextTest(unittest.TestCase):
    def test_screen_lines_are_joined_paragraphs_kept(self):
        self.assertEqual(lens.speech_text('one\ntwo  three\n\nfour\n'), 'one two three\n\nfour')

    def test_nothing_to_say(self):
        self.assertEqual(lens.speech_text('... | —\n'), '')


if __name__ == '__main__':
    unittest.main()
