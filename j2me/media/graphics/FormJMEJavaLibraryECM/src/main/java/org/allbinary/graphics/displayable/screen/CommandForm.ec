/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.graphics.displayable.screen
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Form"
import "MyCommandInterface"
import "MenuListener"
import "NullUtil"
import "NullCommandListener"
import "StringUtil"
import "BasicColorFactory"
import "LogUtil"
import "CommonStrings"
import "ScreenRepaintProcessorFactory"
import "Processor"
import "ABStack"
import "StdUtil"
import "CommandListener"
import "BasicColor"
import "Command"

public class CommandForm : Form
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   Processor repaintProcessor;
   ABStack commandStack;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MyCommandInterface") || !strcmp(jname, "MenuListener") || !strcmp(jname, "GameKeyEventSourceInterface") || Form::jimplements(jname);
   }

   void jfields_CommandForm()
   {
      ScreenRepaintProcessorFactory jtemp6;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    jtemp6 = ScreenRepaintProcessorFactory_getInstance();
    this.repaintProcessor = jtemp6.create(this);
   }
   CommandForm jinit_CommandForm_4(JObject commandListener, JString formTitle, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
   {
      StdUtil jtemp7;
      {
        jinit_Form_1(formTitle);
        jfields_CommandForm();
        jtemp7 = StdUtil_getInstance();
        this.commandStack = jtemp7.createStack();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.repaintProcessor.process();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual void initCommands(JObject cmdListener)
   {
   }
   virtual void open()
   {
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("open"));
   }
   virtual void close()
   {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CLOSE);
   }
   virtual void update()
   {
        this.repaintProcessor.process();
   }
   virtual int getSourceId()
   {
        return 0;
   }
   virtual void addCommand_1_Command(Command command)
   {
        this.commandStack.push(command);
        Form::addCommand_1_Command(command);
   }
   virtual void removeAllCommands()
   {
        int size;
        size = this.commandStack.size();
        { int index; for (index = 0; index < size; index++) {
            Form::removeCommand_1_Command(((Command)(this.commandStack.pop())));
        } }
   }
};

JObject CommandForm_NULL_COMMAND_FORM;

void CommandForm_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   CommandForm_NULL_COMMAND_FORM = jtemp1.NULL_OBJECT;
}

CommandForm CommandForm_getNullCommandForm()
{
      NullUtil jtemp2;
      StringUtil jtemp3;
      BasicColorFactory jtemp4;
      BasicColorFactory jtemp5;
        jtemp2 = NullUtil_getInstance();
        if ((CommandForm_jclinit(), CommandForm_NULL_COMMAND_FORM) == jtemp2.NULL_OBJECT) {
            jtemp3 = StringUtil_getInstance();
            jtemp4 = BasicColorFactory_getInstance();
            jtemp5 = BasicColorFactory_getInstance();
            CommandForm_NULL_COMMAND_FORM = (CommandForm { }).jinit_CommandForm_4((NullCommandListener_jclinit(), NullCommandListener_NULL_COMMAND_LISTENER), jtemp3.EMPTY_STRING, jtemp4.BLACK, jtemp5.WHITE);
        }
        return ((CommandForm)((CommandForm_jclinit(), CommandForm_NULL_COMMAND_FORM)));
}


