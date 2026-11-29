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
// package org.allbinary.content
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "Command"

public class CommandUriAction : JObject
{
public:
   LogUtil logUtil;

   void jfields_CommandUriAction()
   {
    this.logUtil = LogUtil_getInstance();
   }

   CommandUriAction jinit_CommandUriAction_0()
   {
      jinit_JObject_0();
      jfields_CommandUriAction();
      return this;
   }
   virtual void add(Command command, JString url)
   {
   }
   virtual void process(Command command)
   {
   }
};

CommandUriAction CommandUriAction_instance;

void CommandUriAction_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CommandUriAction_instance = (CommandUriAction { }).jinit_CommandUriAction_0();
}

CommandUriAction CommandUriAction_getInstance()
{
        return (CommandUriAction_jclinit(), CommandUriAction_instance);
}


