namespace shop
{
    public class Class
    {
        public Class() { }
        public Class(string name) { }
        public Class(string name, int age) { }
        public static implicit operator Class(string name) { return new Class(name); }
    }
}
