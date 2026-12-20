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
import "LogUtil"
import "ScaleProperties"
import "ABToGBUtil"
import "AllBinaryGameCanvas"
import "Font"
import "CustomTextBox2"
import "StringUtil"
import "TextField"
import "CustomTextBox"
import "CustomTextBoxIndexedAnimation"
import "Animation"

public class CustomTextBoxIndexedAnimationFactory : JObject
{
public:
   LogUtil logUtil;
   ScaleProperties scaleProperties;
   int maxLength;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_CustomTextBoxIndexedAnimationFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CustomTextBoxIndexedAnimationFactory jinit_CustomTextBoxIndexedAnimationFactory_2(int fontSize, int maxLength)
   {
      jinit_JObject_0();
      jfields_CustomTextBoxIndexedAnimationFactory();
      {
        this.scaleProperties = (ScaleProperties { }).jinit_ScaleProperties_0();
        this.scaleProperties.scaleHeight = fontSize;
        this.maxLength = maxLength;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
      AllBinaryGameLayerManager jtemp3;
      AllBinaryGameLayerManager jtemp4;
        ABToGBUtil abToGBUtil;
        AllBinaryGameCanvas abCanvas;
        Font font;
        CustomTextBox customTextBox;
        abToGBUtil = ABToGBUtil_getInstance();
        abCanvas = ((AllBinaryGameCanvas)(abToGBUtil.abCanvas));
        font = Font_getFont_3_intintint((Font_jclinit(), Font_FACE_SYSTEM), (Font_jclinit(), Font_STYLE_PLAIN), this.scaleProperties.scaleHeight);
        jtemp1 = StringUtil_getInstance();
        jtemp2 = StringUtil_getInstance();
        jtemp3 = abCanvas.getLayerManager();
        jtemp4 = abCanvas.getLayerManager();
        customTextBox = (CustomTextBox2 { }).jinit_CustomTextBox2_8(abCanvas.getCustomCommandListener(), jtemp1.EMPTY_STRING, jtemp2.EMPTY_STRING, this.maxLength, (TextField_jclinit(), TextField_ANY), font, jtemp3.getBackgroundBasicColor(), jtemp4.getForegroundBasicColor());
        return (CustomTextBoxIndexedAnimation { }).jinit_CustomTextBoxIndexedAnimation_1(customTextBox);
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
        int fontSize;
        fontSize = this.scaleProperties.scaleHeight;
        this.scaleProperties = scaleProperties;
        if (this.scaleProperties.scaleHeight < 6) {
            this.scaleProperties.scaleHeight = fontSize;
        }
   }
};


void CustomTextBoxIndexedAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


