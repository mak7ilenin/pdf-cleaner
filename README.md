# PDF Background Cleaner (Batch)

This script processes PDF files to reduce toner usage when printing.

## Features
- Converts pages to grayscale
- Removes light-colored backgrounds
- Keeps text readable
- Processes all PDFs in a folder automatically

## Special handling
- First page (cover) is processed differently:
  - Converts white text on colored background into black text on white
- Remaining pages are optimized for printing

## Requirements
- [ImageMagick](https://imagemagick.org/download/#gsc.tab=0)
- [Ghostscript](https://www.ghostscript.com/releases/gsdnld.html)

## Usage
1. Set your Ghostscript path in the script
2. Place `.bat` file in folder with PDFs
3. Run it
4. Cleaned files will appear in `/out`