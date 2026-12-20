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
// package org.allbinary.animation.text
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnimationInterfaceFactoryInterface"
import "AnimationBehaviorFactory"
import "LogUtil"
import "BasicColorFactory"
import "BasicColor"
import "Font"
import "ScaleProperties"
import "CustomTextAnimation"
import "AdjustCustomTextAnimation"
import "Animation"

public class CustomTextAnimationFactory : JObject
{
public:
   LogUtil logUtil;
   AnimationBehaviorFactory animationBehaviorFactory;
   BasicColor basicColor;
   JString text;
   int initScaleHeight;
   int dx;
   int dy;
   Font font;
   ScaleProperties scaleProperties;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_CustomTextAnimationFactory()
   {
      BasicColorFactory jtemp1;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = BasicColorFactory_getInstance();
    this.basicColor = jtemp1.BLACK;
    this.dx = 0;
    this.dy = 0;
   }
   CustomTextAnimationFactory jinit_CustomTextAnimationFactory_3(JString text, int fontSize, AnimationBehaviorFactory animationBehaviorFactory)
   {
      jinit_JObject_0();
      jfields_CustomTextAnimationFactory();
      {
        this.scaleProperties = (ScaleProperties { }).jinit_ScaleProperties_0();
        this.text = text;
        this.scaleProperties.scaleHeight = fontSize - (fontSize / 4);
        this.initScaleHeight = this.scaleProperties.scaleHeight;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.font = Font_getFont_3_intintint((Font_jclinit(), Font_FACE_SYSTEM), (Font_jclinit(), Font_STYLE_PLAIN), this.initScaleHeight);
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        CustomTextAnimation customTextAnimation;
        customTextAnimation = null;
        if (this.dx != 0 || this.dy != 0) {
            customTextAnimation = (AdjustCustomTextAnimation { }).jinit_AdjustCustomTextAnimation_5(this.text, this.scaleProperties.scaleHeight, this.dx, this.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            customTextAnimation = (CustomTextAnimation { }).jinit_CustomTextAnimation_3(this.text, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance());
        }
        customTextAnimation.setBasicColorP(this.basicColor);
        return customTextAnimation;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
   virtual int getWidth()
   {
        return this.font.stringWidth_1_String(this.text);
   }
   virtual int getHeight()
   {
        return this.font.getHeight_0();
   }
};


void CustomTextAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

CustomTextAnimationFactory CustomTextAnimationFactory_createDXY(JString text, int fontSize, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
{
        CustomTextAnimationFactory customTextAnimationFactory;
        customTextAnimationFactory = (CustomTextAnimationFactory { }).jinit_CustomTextAnimationFactory_3(text, fontSize, animationBehaviorFactory);
        customTextAnimationFactory.dx = dx;
        customTextAnimationFactory.dy = dy;
        return customTextAnimationFactory;
}


