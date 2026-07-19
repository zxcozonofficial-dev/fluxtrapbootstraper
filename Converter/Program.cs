using System;
using System.Drawing;
using System.IO;
using System.Collections.Generic;

class Program {
    static void Main(string[] args) {
        string outputPath = args[args.Length - 1];
        List<byte[]> imagesData = new List<byte[]>();
        List<Size> dimensions = new List<Size>();

        for (int i = 0; i < args.Length - 1; i++) {
            using (Bitmap bmp = new Bitmap(args[i])) {
                dimensions.Add(new Size(bmp.Width, bmp.Height));
                using (MemoryStream ms = new MemoryStream()) {
                    bmp.Save(ms, System.Drawing.Imaging.ImageFormat.Png);
                    imagesData.Add(ms.ToArray());
                }
            }
        }

        using (FileStream fs = new FileStream(outputPath, FileMode.Create)) {
            // Header
            fs.WriteByte(0); fs.WriteByte(0);
            fs.WriteByte(1); fs.WriteByte(0);
            fs.WriteByte((byte)imagesData.Count); fs.WriteByte(0);

            int offset = 6 + 16 * imagesData.Count;

            for (int i = 0; i < imagesData.Count; i++) {
                int w = dimensions[i].Width > 255 ? 0 : dimensions[i].Width;
                int h = dimensions[i].Height > 255 ? 0 : dimensions[i].Height;
                fs.WriteByte((byte)w);
                fs.WriteByte((byte)h);
                fs.WriteByte(0); fs.WriteByte(0);
                fs.WriteByte(1); fs.WriteByte(0);
                fs.WriteByte(32); fs.WriteByte(0);
                
                int size = imagesData[i].Length;
                fs.WriteByte((byte)(size & 0xFF));
                fs.WriteByte((byte)((size >> 8) & 0xFF));
                fs.WriteByte((byte)((size >> 16) & 0xFF));
                fs.WriteByte((byte)((size >> 24) & 0xFF));

                fs.WriteByte((byte)(offset & 0xFF));
                fs.WriteByte((byte)((offset >> 8) & 0xFF));
                fs.WriteByte((byte)((offset >> 16) & 0xFF));
                fs.WriteByte((byte)((offset >> 24) & 0xFF));

                offset += size;
            }

            for (int i = 0; i < imagesData.Count; i++) {
                fs.Write(imagesData[i], 0, imagesData[i].Length);
            }
        }
    }
}
