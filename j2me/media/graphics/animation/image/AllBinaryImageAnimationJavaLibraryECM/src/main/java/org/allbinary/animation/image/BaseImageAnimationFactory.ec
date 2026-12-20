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
// package org.allbinary.animation.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnimationInterfaceFactoryInterface"
import "Image"
import "AnimationBehaviorFactory"
import "AnimationFactoryImageScaleUtil"
import "AnimationFactoryInitializationVisitor"
import "ScaleProperties"
import "NullAnimationFactory"
import "Animation"
import "CommonSeps"
import "CommonLabels"
import "StringMaker"

public class BaseImageAnimationFactory : JObject
{
public:
   AnimationFactoryImageScaleUtil animationFactoryImageScaleUtil;
   Image image;
   AnimationBehaviorFactory animationBehaviorFactory;
   int * sequenceArray;
   AnimationFactoryInitializationVisitor animationFactoryInitializationVisitor;
   ScaleProperties scaleProperties;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_BaseImageAnimationFactory()
   {
    this.animationFactoryImageScaleUtil = AnimationFactoryImageScaleUtil_getInstance();
    this.scaleProperties = (ScaleProperties_jclinit(), ScaleProperties_instance);
   }
   BaseImageAnimationFactory jinit_BaseImageAnimationFactory_7(Image image, int * sequenceArray, int width, int height, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
   {
      jinit_JObject_0();
      jfields_BaseImageAnimationFactory();
      {
        this.animationFactoryInitializationVisitor = (AnimationFactoryInitializationVisitor { }).jinit_AnimationFactoryInitializationVisitor_0();
        this.image = image;
        this.animationFactoryInitializationVisitor.width = width;
        this.animationFactoryInitializationVisitor.height = height;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.sequenceArray = sequenceArray;
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
      NullAnimationFactory jtemp1;
        jtemp1 = NullAnimationFactory_getFactoryInstance();
        return jtemp1.getInstance1(instanceId);
   }
   virtual Image getImage()
   {
        return this.image;
   }
   virtual int * getSequenceArray()
   {
        return this.sequenceArray;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
        this.scaleProperties = scaleProperties;
        if (this.scaleProperties.shouldScale) {
            this.scaleProperties.scaleWidth = ((int) (((float) this.animationFactoryInitializationVisitor.width) * this.scaleProperties.scaleX));
            this.scaleProperties.scaleHeight = ((int) (((float) this.animationFactoryInitializationVisitor.height) * this.scaleProperties.scaleY));
        } else {
        }
   }
   virtual AnimationFactoryInitializationVisitor getAnimationFactoryInitializationVisitorP()
   {
        return this.animationFactoryInitializationVisitor;
   }
   virtual ScaleProperties getScalePropertiesP()
   {
        return this.scaleProperties;
   }
   virtual JString toString()
   {
        CommonSeps commonSeps;
        CommonLabels commonLabels;
        StringMaker stringBuffer;
        commonSeps = CommonSeps_getInstance();
        commonLabels = CommonLabels_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_objectToString(this));
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.image.getHeight_0());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(this.animationFactoryInitializationVisitor.toString());
        return stringBuffer.toString();
   }
};


void BaseImageAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

BaseImageAnimationFactory BaseImageAnimationFactory_createFactoryBase(Image image, int * sequenceArray, int width, int height, AnimationBehaviorFactory animationBehaviorFactory)
{
        return (BaseImageAnimationFactory { }).jinit_BaseImageAnimationFactory_7(image, (void *)(sequenceArray), width, height, 0, 0, animationBehaviorFactory);
}


