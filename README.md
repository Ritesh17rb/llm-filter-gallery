# Image Filters Discovery with LLMs

## Quick Setup

The committed filters in this repo require:

- `ffmpeg` available on `PATH`
- Python 3 with the packages in `requirements.txt`

Install the Python dependencies with:

```bash
python3 -m pip install -r requirements.txt
```

Then you can run a filter directly, for example:

```bash
bash output/photo-claude-code-v26/filter.sh inputs/photo.avif
```

Each filter writes its rendered result to `output.webp` inside that filter's output folder.

## Optional Tooling For Further Exploration

These tools are not required to run the committed gallery outputs, but they were part of the broader exploration workflow:

```bash
# Install ImageMagick
cd ~/.local/bin; curl -L https://imagemagick.org/archive/binaries/magick -o magick && chmod +x magick

# Copy a 2-year old clone of Fred's ImageMagick Scripts into fred/bin
git clone --depth 1 https://github.com/milahu/imagemagick-scripts fred

cd fred/bin
rg --no-filename --no-line-number '# (NAME|PURPOSE|DESCRIPTION)' -A 3 * > fred-imagemagick-scripts-descriptions.txt

# Install GMIC
wget https://gmic.eu/get_file.php?file=linux/gmic_3.7.0_ubuntu24-04_noble_amd64.deb
sudo apt install ./gmic_*.deb
```
