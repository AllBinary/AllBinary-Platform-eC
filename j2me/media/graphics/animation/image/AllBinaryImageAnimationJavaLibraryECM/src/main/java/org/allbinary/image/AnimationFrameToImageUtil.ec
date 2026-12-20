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
import "GameFeatureImageCacheFactory"
import "Image"
import "Graphics"
import "Animation"

public class AnimationFrameToImageUtil : JObject
{
public:

   AnimationFrameToImageUtil jinit_AnimationFrameToImageUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual Image getInstanceTranslate(int width, int height, Animation animationInterface)
   {
      ImageCache jtemp1;
        Image image;
        Graphics graphics;
        int tranlateX;
        int tranlateY;
        
        jtemp1 = GameFeatureImageCacheFactory_getInstance();
        image = jtemp1.get_(JR_getClass((AnimationFrameToImageUtil_jclinit(), AnimationFrameToImageUtil_instance)).getName(), ((width * 3) >> 1), ((height * 3) >> 1));
        graphics = image.getGraphics_0();
        tranlateX = (width >> 2);
        tranlateY = (height >> 2);
        graphics.translate_2_intint(tranlateX, tranlateY);
        animationInterface.paintXY(graphics, 0, 0);
        graphics.translate_2_intint(-tranlateX, -tranlateY);
        return image;
   }
   virtual Image getInstanceWH(int width, int height, Animation animationInterface)
   {
      ImageCache jtemp3;
        Image image;
        Graphics graphics;
        
        jtemp3 = GameFeatureImageCacheFactory_getInstance();
        image = jtemp3.get_(JR_getClass((AnimationFrameToImageUtil_jclinit(), AnimationFrameToImageUtil_instance)).getName(), width, height);
        graphics = image.getGraphics_0();
        animationInterface.paintXY(graphics, 0, 0);
        return image;
   }
};

AnimationFrameToImageUtil AnimationFrameToImageUtil_instance;

void AnimationFrameToImageUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AnimationFrameToImageUtil_instance = (AnimationFrameToImageUtil { }).jinit_AnimationFrameToImageUtil_0();
}

AnimationFrameToImageUtil AnimationFrameToImageUtil_getInstance()
{
        return (AnimationFrameToImageUtil_jclinit(), AnimationFrameToImageUtil_instance);
}


