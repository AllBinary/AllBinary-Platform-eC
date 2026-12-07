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
// package org.allbinary.graphics.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Processor"
import "PlayerGameInputCompositeInterface"

public class FormPlayerGameInputProcessor : Processor
{
public:
   JObject playerGameInputCompositeInterface;
   FormPlayerGameInputProcessor jinit_FormPlayerGameInputProcessor_1(JObject playerGameInputCompositeInterface)
   {
      jinit_Processor_0();
      {
        this.playerGameInputCompositeInterface = playerGameInputCompositeInterface;
      }
      return this;
   }
   virtual void process()
   {
      PlayerGameInput jtemp1;
        jtemp1 = ((PlayerGameInput)((void * (*)(void *))JR_method(this.playerGameInputCompositeInterface, "getPlayerGameInput"))(this.playerGameInputCompositeInterface));
        jtemp1.update();
   }
};


void FormPlayerGameInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


