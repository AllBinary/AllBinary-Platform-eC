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
// package org.allbinary.graphics.displayable.command
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Command"
import "StringUtil"

public class MyCommandsFactory : JObject
{
public:
   Command NO_COMMAND;
   Command GAUGE_CHANGE;
   Command SET_DISPLAYABLE;
   Command PAUSE_COMMAND;
   Command RESUME_COMMAND;

   void jfields_MyCommandsFactory()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
      StringUtil jtemp4;
      StringUtil jtemp5;
      StringUtil jtemp6;
    jtemp1 = StringUtil_getInstance();
    jtemp2 = StringUtil_getInstance();
    this.NO_COMMAND = (Command { }).jinit_Command_4(jtemp1.EMPTY_STRING, jtemp2.EMPTY_STRING, -1, -1);
    jtemp3 = StringUtil_getInstance();
    this.GAUGE_CHANGE = (Command { }).jinit_Command_4(JR_lit("GAUGE_CHANGE"), jtemp3.EMPTY_STRING, (Command_jclinit(), Command_ITEM), 1);
    jtemp4 = StringUtil_getInstance();
    this.SET_DISPLAYABLE = (Command { }).jinit_Command_4(JR_lit("Display"), jtemp4.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 2);
    jtemp5 = StringUtil_getInstance();
    this.PAUSE_COMMAND = (Command { }).jinit_Command_4(JR_lit("Pause"), jtemp5.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 0);
    jtemp6 = StringUtil_getInstance();
    this.RESUME_COMMAND = (Command { }).jinit_Command_4(JR_lit("Resume"), jtemp6.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 0);
   }
   MyCommandsFactory jinit_MyCommandsFactory_0()
   {
      jinit_JObject_0();
      jfields_MyCommandsFactory();
      {
      }
      return this;
   }
};

MyCommandsFactory MyCommandsFactory_instance;

void MyCommandsFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MyCommandsFactory_instance = (MyCommandsFactory { }).jinit_MyCommandsFactory_0();
}

MyCommandsFactory MyCommandsFactory_getInstance()
{
        return (MyCommandsFactory_jclinit(), MyCommandsFactory_instance);
}


