/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.android.view
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class BaseViewWrapper : JObject
{
public:

   BaseViewWrapper jinit_BaseViewWrapper_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void invalidate()
   {
   }
   virtual void postInvalidate()
   {
   }
};

BaseViewWrapper BaseViewWrapper_NULL_VIEW_WRAPPER;

void BaseViewWrapper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BaseViewWrapper_NULL_VIEW_WRAPPER = (BaseViewWrapper { }).jinit_BaseViewWrapper_0();
}


