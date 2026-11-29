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
// package org.allbinary.logic.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ScaleFactorFactory : JObject
{
public:
   int DEFAULT_SCALE_FACTOR;
   int DEFAULT_SCALE_VALUE;

   void jfields_ScaleFactorFactory()
   {
    this.DEFAULT_SCALE_FACTOR = 10;
    this.DEFAULT_SCALE_VALUE = 1024;
   }

   ScaleFactorFactory jinit_ScaleFactorFactory_0()
   {
      jinit_JObject_0();
      jfields_ScaleFactorFactory();
      return this;
   }
};

ScaleFactorFactory ScaleFactorFactory_instance;

void ScaleFactorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ScaleFactorFactory_instance = (ScaleFactorFactory { }).jinit_ScaleFactorFactory_0();
}

ScaleFactorFactory ScaleFactorFactory_getInstance()
{
        return (ScaleFactorFactory_jclinit(), ScaleFactorFactory_instance);
}


