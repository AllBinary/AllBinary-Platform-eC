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
// package org.allbinary.thread
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class BaseImageLoadingProcessor : JObject
{
public:

   BaseImageLoadingProcessor jinit_BaseImageLoadingProcessor_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void runTask()
   {
   }
};

BaseImageLoadingProcessor BaseImageLoadingProcessor_instance;

void BaseImageLoadingProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BaseImageLoadingProcessor_instance = (BaseImageLoadingProcessor { }).jinit_BaseImageLoadingProcessor_0();
}

BaseImageLoadingProcessor BaseImageLoadingProcessor_getInstance()
{
        return (BaseImageLoadingProcessor_jclinit(), BaseImageLoadingProcessor_instance);
}


