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
// package org.allbinary.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Image"
import "AnimationFrameToImageUtil"
import "IndexedAnimation"

public class IndexedAnimationToImageArrayUtil : JObject
{
public:

   IndexedAnimationToImageArrayUtil jinit_IndexedAnimationToImageArrayUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void IndexedAnimationToImageArrayUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Image * IndexedAnimationToImageArrayUtil_getInstance3(int width, int height, IndexedAnimation sequentialAnimationInterface)
{
      AnimationFrameToImageUtil jtemp1;
        int size;
        Image * imageArray;
        size = sequentialAnimationInterface.getAnimationSize();
        imageArray = ((Image *) JR_newArray(sizeof(Image), size));
        { int index; for (index = 0; index < size; index++) {
            sequentialAnimationInterface.setFrame(index);
            jtemp1 = AnimationFrameToImageUtil_getInstance();
            imageArray[JR_index((void *)(imageArray), index)] = jtemp1.getInstanceWH(width, height, sequentialAnimationInterface);
        } }
        return imageArray;
}


