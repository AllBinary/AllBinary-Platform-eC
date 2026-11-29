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
// package org.allbinary.midlet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class MidletStrings : JObject
{
public:
   JString COMMAND_ACTION;

   void jfields_MidletStrings()
   {
    this.COMMAND_ACTION = JR_lit("commandAction");
   }

   MidletStrings jinit_MidletStrings_0()
   {
      jinit_JObject_0();
      jfields_MidletStrings();
      return this;
   }
};

MidletStrings MidletStrings_instance;

void MidletStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MidletStrings_instance = (MidletStrings { }).jinit_MidletStrings_0();
}

MidletStrings MidletStrings_getInstance()
{
        return (MidletStrings_jclinit(), MidletStrings_instance);
}


