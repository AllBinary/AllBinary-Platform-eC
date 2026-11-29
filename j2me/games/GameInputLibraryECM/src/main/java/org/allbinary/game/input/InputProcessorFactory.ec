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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputProcessor"

public class InputProcessorFactory : JObject
{
public:
   InputProcessor inputProcessor;

   void jfields_InputProcessorFactory()
   {
    this.inputProcessor = (InputProcessor { }).jinit_InputProcessor_0();
   }

   InputProcessorFactory jinit_InputProcessorFactory_0()
   {
      jinit_JObject_0();
      jfields_InputProcessorFactory();
      return this;
   }
   virtual InputProcessor getInputProcessor()
   {
        return this.inputProcessor;
   }
};

InputProcessorFactory InputProcessorFactory_instance;

void InputProcessorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputProcessorFactory_instance = (InputProcessorFactory { }).jinit_InputProcessorFactory_0();
}

InputProcessorFactory InputProcessorFactory_getInstance()
{
        return (InputProcessorFactory_jclinit(), InputProcessorFactory_instance);
}


