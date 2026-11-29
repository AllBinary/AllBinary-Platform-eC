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
import "CommandTextItemArrayFactory"
import "LimitCommandsVisitor"

public class DemoLimitedCommandTextItemArrayFactory : JObject
{
public:
   CommandTextItemArrayFactory commandTextItemArrayFactory;

   void jfields_DemoLimitedCommandTextItemArrayFactory()
   {
    this.commandTextItemArrayFactory = (CommandTextItemArrayFactory { }).jinit_CommandTextItemArrayFactory_1((LimitCommandsVisitor { }).jinit_LimitCommandsVisitor_0());
   }

   DemoLimitedCommandTextItemArrayFactory jinit_DemoLimitedCommandTextItemArrayFactory_0()
   {
      jinit_JObject_0();
      jfields_DemoLimitedCommandTextItemArrayFactory();
      return this;
   }
   virtual CommandTextItemArrayFactory getCommandTextItemArrayFactory()
   {
        return this.commandTextItemArrayFactory;
   }
};

DemoLimitedCommandTextItemArrayFactory DemoLimitedCommandTextItemArrayFactory_instance;

void DemoLimitedCommandTextItemArrayFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DemoLimitedCommandTextItemArrayFactory_instance = (DemoLimitedCommandTextItemArrayFactory { }).jinit_DemoLimitedCommandTextItemArrayFactory_0();
}

DemoLimitedCommandTextItemArrayFactory DemoLimitedCommandTextItemArrayFactory_getInstance()
{
        return (DemoLimitedCommandTextItemArrayFactory_jclinit(), DemoLimitedCommandTextItemArrayFactory_instance);
}


