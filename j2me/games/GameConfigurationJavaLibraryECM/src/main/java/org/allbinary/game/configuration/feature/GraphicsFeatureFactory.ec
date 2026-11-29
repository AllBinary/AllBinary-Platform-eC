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
// package org.allbinary.game.configuration.feature
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GraphicsFeature"
import "StringUtil"

public class GraphicsFeatureFactory : JObject
{
public:
   GraphicsFeature NONE;
   GraphicsFeature TRANSPARENT_IMAGE_CREATION;
   GraphicsFeature IMAGE_GRAPHICS;
   GraphicsFeature IMAGE_ROTATION_ON_THE_FLY;
   GraphicsFeature IMAGE_TO_ARRAY_GRAPHICS;
   GraphicsFeature SPRITE_QUARTER_ROTATION_GRAPHICS;
   GraphicsFeature SPRITE_FULL_GRAPHICS;
   GraphicsFeature VECTOR_GRAPHICS;
   GraphicsFeature VECTOR_TO_IMAGE_GRAPHICS;

   void jfields_GraphicsFeatureFactory()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.NONE = (GraphicsFeature { }).jinit_GraphicsFeature_1(jtemp1.NULL_STRING);
    this.TRANSPARENT_IMAGE_CREATION = (GraphicsFeature { }).jinit_GraphicsFeature_1(JR_lit("Transparent Image Creation"));
    this.IMAGE_GRAPHICS = (GraphicsFeature { }).jinit_GraphicsFeature_1(JR_lit("Image Graphics"));
    this.IMAGE_ROTATION_ON_THE_FLY = (GraphicsFeature { }).jinit_GraphicsFeature_1(JR_lit("Image Rotated On The Fly"));
    this.IMAGE_TO_ARRAY_GRAPHICS = (GraphicsFeature { }).jinit_GraphicsFeature_1(JR_lit("Image To Array Graphics"));
    this.SPRITE_QUARTER_ROTATION_GRAPHICS = (GraphicsFeature { }).jinit_GraphicsFeature_1(JR_lit("Sprite Quarter Rotation Graphics"));
    this.SPRITE_FULL_GRAPHICS = (GraphicsFeature { }).jinit_GraphicsFeature_1(JR_lit("Sprite Full Rotation Graphics"));
    this.VECTOR_GRAPHICS = (GraphicsFeature { }).jinit_GraphicsFeature_1(JR_lit("BasicArrayList Graphics"));
    this.VECTOR_TO_IMAGE_GRAPHICS = (GraphicsFeature { }).jinit_GraphicsFeature_1(JR_lit("BasicArrayList To Image Graphics"));
   }
   GraphicsFeatureFactory jinit_GraphicsFeatureFactory_0()
   {
      jinit_JObject_0();
      jfields_GraphicsFeatureFactory();
      {
      }
      return this;
   }
};

GraphicsFeatureFactory GraphicsFeatureFactory_instance;

void GraphicsFeatureFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GraphicsFeatureFactory_instance = (GraphicsFeatureFactory { }).jinit_GraphicsFeatureFactory_0();
}

GraphicsFeatureFactory GraphicsFeatureFactory_getInstance()
{
        return (GraphicsFeatureFactory_jclinit(), GraphicsFeatureFactory_instance);
}


