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
   virtual void setFullScreenMode(bool mode)
   {
   }
   virtual void sizeChanged_2(int w, int h)
   {
   }
   virtual Stack getCommandStack()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isCommand(Command command)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void addCommand(Command command)
   {
   }
   virtual void removeCommand(Command command)
   {
   }
   virtual void removeAllCommands()
   {
   }
   virtual void setCommandListener(JObject l)
   {
   }
   virtual JObject getCustomCommandListener()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isPaused()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void removePauseCommand()
   {
   }
   virtual void pause()
   {
   }
   virtual void unPause()
   {
   }
   virtual void process()
   {
   }
   virtual void paint(Graphics graphics)
   {
   }
   virtual void destroy()
   {
   }
   virtual void setPaused(bool isPaused)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void pointerDragged(int x, int y)
   {
   }
   virtual void pointerPressed(int x, int y)
   {
   }
   virtual void pointerReleased(int x, int y)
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


