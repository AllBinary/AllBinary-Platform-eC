// Generated Code Do Not Modify
// package javax.microedition.lcdui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommandListener"
import "Command"
import "Displayable"

public class NullCommandListener : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CommandListener") || JObject::jimplements(jname);
   }

   NullCommandListener jinit_NullCommandListener_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void commandAction_2_CommandDisplayable(Command c, Displayable d)
   {
   }
};

NullCommandListener NullCommandListener_NULL_COMMAND_LISTENER;

void NullCommandListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullCommandListener_NULL_COMMAND_LISTENER = (NullCommandListener { }).jinit_NullCommandListener_0();
}


