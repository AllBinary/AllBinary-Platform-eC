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
// package javax.microedition.lcdui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PlatformImage"

//PlatformNullImageJavaLibrary
public class PostLoadPlatformImage : PlatformImage
{
public:

   PostLoadPlatformImage jinit_PostLoadPlatformImage_0()
   {
      jinit_PlatformImage_0();
      return this;
   }
};

PostLoadPlatformImage PostLoadPlatformImage_instance;

void PostLoadPlatformImage_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PostLoadPlatformImage_instance = (PostLoadPlatformImage { }).jinit_PostLoadPlatformImage_0();
}

PostLoadPlatformImage PostLoadPlatformImage_getInstance()
{
        return (PostLoadPlatformImage_jclinit(), PostLoadPlatformImage_instance);
}


