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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "CommandFormInputProcessor"
import "Command"
import "MyCanvas"
import "CommandListener"

public class CommandRunnable : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CommandFormInputProcessor commandFormInputProcessor;
   Command command;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_CommandRunnable()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   CommandRunnable jinit_CommandRunnable_2(CommandFormInputProcessor commandFormInputProcessor, Command command)
   {
      jinit_JObject_0();
      jfields_CommandRunnable();
      {
        this.commandFormInputProcessor = commandFormInputProcessor;
        this.command = command;
      }
      return this;
   }
   virtual void run()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            MyCanvas canvas;
            JObject commandListener;
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            canvas = this.commandFormInputProcessor.getCanvas();
            commandListener = canvas.getCustomCommandListener();
            ((void (*)(void *, void *, void *))JR_method(commandListener, "commandAction_2_CommandDisplayable"))(commandListener, this.command, canvas);
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void CommandRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


