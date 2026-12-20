/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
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
import "CommandListener"
import "Command"
import "Canvas"

public class AboutCommandProcessor : JObject
{
public:

   AboutCommandProcessor jinit_AboutCommandProcessor_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void process(JObject midletCommandListener, Command command, Canvas canvas)
   {
        ((void (*)(void *, void *, void *))JR_method(midletCommandListener, "commandAction_2_CommandDisplayable"))(midletCommandListener, command, canvas);
   }
};

AboutCommandProcessor AboutCommandProcessor_instance;

void AboutCommandProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AboutCommandProcessor_instance = (AboutCommandProcessor { }).jinit_AboutCommandProcessor_0();
}

AboutCommandProcessor AboutCommandProcessor_getInstance()
{
        return (AboutCommandProcessor_jclinit(), AboutCommandProcessor_instance);
}


