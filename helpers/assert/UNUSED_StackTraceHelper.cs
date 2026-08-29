using Godot;
using System;

public partial class StackTraceHelper : Node
{
    public static string GetStackTrace()
    {
        String result;
        result = System.Environment.StackTrace;
        return result;
    }    
}
