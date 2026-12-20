/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Canvas"
import "DisplayableInterface"
import "MyCommandInterface"
import "LogUtil"
import "CommonStrings"
import "CanvasStrings"
import "StringUtil"
import "DisplayInfoSingleton"
import "BasicArrayList"
import "ABStack"
import "NullCommandListener"
import "CommandListener"
import "StdUtil"
import "Command"
import "MyCommandsFactory"
import "Graphics"
import "TouchJ2ME"
import "Sound"

public class MyCanvas : Canvas
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CanvasStrings canvasStrings;
   StringUtil stringUtil;
   DisplayInfoSingleton displayInfo;
   JString name;
   BasicArrayList childNameList;
   ABStack commandStack;
   JObject commandListener;
   bool paused;
   TouchJ2ME touchME;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DisplayableInterface") || !strcmp(jname, "MyCommandInterface") || Canvas::jimplements(jname);
   }

   void jfields_MyCanvas()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.canvasStrings = CanvasStrings_getInstance();
    this.stringUtil = StringUtil_getInstance();
    this.displayInfo = DisplayInfoSingleton_getInstance();
    this.commandListener = (NullCommandListener_jclinit(), NullCommandListener_NULL_COMMAND_LISTENER);
    this.touchME = (TouchJ2ME { }).jinit_TouchJ2ME_0();
   }
   MyCanvas jinit_MyCanvas_2(JString name, BasicArrayList childNameList)
   {
      StdUtil jtemp1;
      jinit_Canvas_0();
      jfields_MyCanvas();
      {
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        this.displayInfo.update(this, this.canvasStrings.CONSTRUCTOR);
        this.name = name;
        this.childNameList = childNameList;
        jtemp1 = StdUtil_getInstance();
        this.commandStack = jtemp1.createStack();
      }
      return this;
   }
   virtual int getWidth_0()
   {
        return Canvas::getWidth_0();
   }
   virtual int getHeight_0()
   {
        return Canvas::getHeight_0();
   }
   virtual void setFullScreenMode_1_boolean(bool mode)
   {
        Canvas::setFullScreenMode_1_boolean(mode);
        this.displayInfo.update(this, this.canvasStrings.SET_FULL_SCREEN_MODE);
   }
   virtual void sizeChanged_2_intint(int w, int h)
   {
        this.displayInfo.update(this, this.canvasStrings.SIZE_CHANGED);
   }
   virtual ABStack getCommandStack()
   {
        return this.commandStack;
   }
   virtual bool isCommand(Command command)
   {
        return this.commandStack.contains(command);
   }
   virtual void addCommand_1_Command(Command command)
   {
        if (!this.commandStack.contains(command)) {
            this.commandStack.push(command);
            Canvas::addCommand_1_Command(command);
        }
   }
   virtual void removeCommand_1_Command(Command command)
   {
        this.commandStack.removeElement(command);
        Canvas::removeCommand_1_Command(command);
   }
   virtual void removeAllCommands()
   {
        int size;
        size = this.commandStack.size();
        { int index; for (index = 0; index < size; index++) {
            Canvas::removeCommand_1_Command(((Command)(this.commandStack.pop())));
        } }
   }
   virtual void setCommandListener_1_CommandListener(JObject l)
   {
        Canvas::setCommandListener_1_CommandListener(l);
        this.commandListener = l;
   }
   virtual JObject getCustomCommandListener()
   {
        return this.commandListener;
   }
   virtual bool isPaused()
   {
        return this.paused;
   }
   virtual void removePauseCommand()
   {
      MyCommandsFactory jtemp2;
        jtemp2 = MyCommandsFactory_getInstance();
        this.removeCommand_1_Command(jtemp2.PAUSE_COMMAND);
   }
   virtual void pause()
   {
      MyCommandsFactory jtemp3;
        this.logUtil.putF(this.commonStrings.START, this, this.canvasStrings.PAUSE);
        this.removePauseCommand();
        jtemp3 = MyCommandsFactory_getInstance();
        this.addCommand_1_Command(jtemp3.RESUME_COMMAND);
        this.setPaused(true);
   }
   virtual void unPause()
   {
      MyCommandsFactory jtemp4;
      MyCommandsFactory jtemp5;
        this.logUtil.putF(this.commonStrings.START, this, this.canvasStrings.UN_PAUSE);
        jtemp4 = MyCommandsFactory_getInstance();
        this.removeCommand_1_Command(jtemp4.RESUME_COMMAND);
        jtemp5 = MyCommandsFactory_getInstance();
        this.addCommand_1_Command(jtemp5.PAUSE_COMMAND);
        this.setPaused(false);
   }
   virtual void process()
   {
        this.displayInfo.process();
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
   }
   virtual void draw(Graphics graphics)
   {
   }
   virtual bool hasChild(MyCanvas displayable)
   {
        return this.childNameList.contains(displayable.name);
   }
   virtual void destroy()
   {
        this.logUtil.putF(JR_lit("Destroyed MyCanvas"), this, JR_lit("destroy"));
   }
   virtual void setPaused(bool isPaused)
   {
        this.paused = isPaused;
   }
   virtual void keyPressedByDevice(int keyCode, int deviceId)
   {
   }
   virtual void keyRepeatedByDevice(int keyCode, int deviceId)
   {
   }
   virtual void keyReleasedByDevice(int keyCode, int deviceId)
   {
   }
   virtual void pointerDragged_2_intint(int x, int y)
   {
        this.touchME.pointerDragged(x, y);
   }
   virtual void pointerPressed_2_intint(int x, int y)
   {
        this.touchME.pointerPressed(x, y);
   }
   virtual void pointerReleased_2_intint(int x, int y)
   {
        this.touchME.pointerReleased(x, y);
   }
   virtual void nextSong(Sound nextSongSound, int leftVolume, int rightVolume)
   {
   }
};


void MyCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


