/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.input.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RTSFormInput"
import "BasicGroupFactory"

public class NullRTSFormInputFactory : JObject
{
public:

   NullRTSFormInputFactory jinit_NullRTSFormInputFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

RTSFormInput NullRTSFormInputFactory_SINGLETON;

void NullRTSFormInputFactory_jclinit()
{
   static bool jdone = false;
      BasicGroupFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = BasicGroupFactory_getInstance();
    
   NullRTSFormInputFactory_SINGLETON = (RTSFormInput { }).jinit_RTSFormInput_1((void *)(jtemp1.NONE_ARRAY));
}

RTSFormInput NullRTSFormInputFactory_getInstance()
{
        return (NullRTSFormInputFactory_jclinit(), NullRTSFormInputFactory_SINGLETON);
}


