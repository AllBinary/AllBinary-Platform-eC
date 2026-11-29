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
// package javax.microedition.lcdui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Image"

public class NullImage : JObject
{
public:

   NullImage jinit_NullImage_0()
   {
      jinit_JObject_0();
      return this;
   }
};

Image * NullImage_NULL_IMAGE_ARRAY;
Image NullImage_NULL_IMAGE;

void NullImage_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullImage_NULL_IMAGE_ARRAY = ((Image *) JR_newArray(sizeof(Image), 0));
   
   NullImage_NULL_IMAGE = (Image { }).jinit_Image_0();
}


