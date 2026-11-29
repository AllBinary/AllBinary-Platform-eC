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
// package org.allbinary.logic.visual.transform.info.objectConfig.generator
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformInfoObjectConfigGenerator"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class BasicGenerator : TransformInfoObjectConfigGenerator
{
public:
   LogUtil logUtil;

   void jfields_BasicGenerator()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasicGenerator jinit_BasicGenerator_0()
   {
      jinit_TransformInfoObjectConfigGenerator_0();
      jfields_BasicGenerator();
      {
      }
      return this;
   }
   virtual JString process(JString input)
   {
      LogConfigTypeFactory jtemp1;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_lit("Processing"), this, this.commonStrings.PROCESS);
        }
        return input;
   }
};


void BasicGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


