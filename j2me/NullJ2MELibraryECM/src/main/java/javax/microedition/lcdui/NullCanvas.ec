// Generated Code Do Not Modify
// package javax.microedition.lcdui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Canvas"
import "Stack"
import "Command"
import "CommandListener"
import "Graphics"

public class NullCanvas : Canvas
{
public:
   NullCanvas jinit_NullCanvas_0()
   {
      jinit_Canvas_0();
      {
      }
      return this;
   }
   virtual void setFullScreenMode_1_boolean(bool mode)
   {
   }
   virtual void sizeChanged_2_intint(int w, int h)
   {
   }
   virtual Stack getCommandStack_0()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isCommand_1_Command(Command command)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void addCommand_1_Command(Command command)
   {
   }
   virtual void removeCommand_1_Command(Command command)
   {
   }
   virtual void removeAllCommands_0()
   {
   }
   virtual void setCommandListener_1_CommandListener(JObject l)
   {
   }
   virtual JObject getCustomCommandListener_0()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isPaused_0()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void removePauseCommand_0()
   {
   }
   virtual void pause_0()
   {
   }
   virtual void unPause_0()
   {
   }
   virtual void process_0()
   {
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
   }
   virtual void destroy_0()
   {
   }
   virtual void setPaused_1_boolean(bool isPaused)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void pointerDragged_2_intint(int x, int y)
   {
   }
   virtual void pointerPressed_2_intint(int x, int y)
   {
   }
   virtual void pointerReleased_2_intint(int x, int y)
   {
   }
};

NullCanvas NullCanvas_NULL_CANVAS;

void NullCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullCanvas_NULL_CANVAS = (NullCanvas { }).jinit_NullCanvas_0();
}


