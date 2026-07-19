using System.Drawing;
using System.IO;

class Program {
    static void Main(string[] args) {
        using (Bitmap bmp = new Bitmap(args[0]))
        using (FileStream fs = new FileStream(args[1], FileMode.Create)) {
            // Write ICO header
            fs.WriteByte(0); fs.WriteByte(0);
            fs.WriteByte(1); fs.WriteByte(0);
            fs.WriteByte(1); fs.WriteByte(0);
            // Write image directory
            int width = bmp.Width > 255 ? 0 : bmp.Width;
            int height = bmp.Height > 255 ? 0 : bmp.Height;
            fs.WriteByte((byte)width);
            fs.WriteByte((byte)height);
            fs.WriteByte(0); fs.WriteByte(0);
            fs.WriteByte(1); fs.WriteByte(0);
            fs.WriteByte(32); fs.WriteByte(0);
            
            MemoryStream ms = new MemoryStream();
            bmp.Save(ms, System.Drawing.Imaging.ImageFormat.Png);
            
            int size = (int)ms.Length;
            fs.WriteByte((byte)(size & 0xFF));
            fs.WriteByte((byte)((size >> 8) & 0xFF));
            fs.WriteByte((byte)((size >> 16) & 0xFF));
            fs.WriteByte((byte)((size >> 24) & 0xFF));
            
            // Image data offset (22 bytes for 1 image)
            fs.WriteByte(22); fs.WriteByte(0); fs.WriteByte(0); fs.WriteByte(0);
            
            ms.Position = 0;
            ms.CopyTo(fs);
        }
    }
}
