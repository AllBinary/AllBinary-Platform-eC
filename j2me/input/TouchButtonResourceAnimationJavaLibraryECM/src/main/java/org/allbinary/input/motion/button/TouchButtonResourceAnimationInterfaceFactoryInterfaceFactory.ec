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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseResourceAnimationInterfaceFactoryInterfaceFactory"
import "StdUtil"
import "ImageCacheFactory"
import "StringMaker"
import "ProgressCanvasFactory"
import "ProgressCanvas"
import "TouchButtonBlankResource"
import "TouchButtonResource"
import "TouchButtonGenericActionResource"
import "TouchButtonStartResource"
import "TouchButtonUpResource"
import "TouchButtonDownResource"
import "TouchButtonTurnLeftResource"
import "TouchButtonTurnRightResource"
import "TouchButtonStrafeLeftResource"
import "TouchButtonStrafeRightResource"
import "Image"
import "NullAnimationFactory"
import "OperatingSystemFactory"
import "ImageCompleteUtil"
import "OneRowSpriteIndexedAnimationFactory"
import "AnimationBehaviorFactory"
import "ImageCache"
import "ResourceLoadingLevelFactory"
import "Features"
import "OpenGLFeatureFactory"

public class TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory : BaseResourceAnimationInterfaceFactoryInterfaceFactory
{
public:
   TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1(JString name)
   {
      StdUtil jtemp1;
      StdUtil jtemp2;
      StdUtil jtemp3;
      {
        jtemp1 = StdUtil_getInstance();
        jtemp2 = StdUtil_getInstance();
        jtemp3 = StdUtil_getInstance();
        jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4(name, jtemp1.createHashtable(), jtemp2.createHashtable(), jtemp3.createHashtable());
      }
      return this;
   }
   virtual void init(int level)
   {
        this.initImageCache(ImageCacheFactory_getInstance(), level);
   }
   virtual void initImageCache(ImageCache imageCache, int level)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      int jtemp7;
      GenericOperatingSystem jtemp8;
      OperatingSystemFactory jtemp9;
      TouchButtonResource jtemp10;
      int jtemp11;
      int jtemp12;
      int jtemp13;
      int jtemp14;
      int jtemp15;
      int jtemp16;
      int jtemp17;
      int jtemp18;
      int jtemp19;
      int jtemp20;
      GenericOperatingSystem jtemp21;
      OperatingSystemFactory jtemp22;
      TouchButtonResource jtemp23;
        int portion;
        JString loadingString;
        int index;
        ProgressCanvas progressCanvas;
        TouchButtonResource touchButtonBlankResource;
        TouchButtonResource touchButtonGenericActionResource;
        TouchButtonResource touchButtonStartResource;
        TouchButtonResource touchButtonUpResource;
        TouchButtonResource touchButtonDownResource;
        TouchButtonResource touchButtonTurnLeftResource;
        TouchButtonResource touchButtonTurnRightResource;
        TouchButtonResource touchButtonStrafeLeftResource;
        TouchButtonResource touchButtonStrafeRightResource;
        Image touchButtonBlankResourceImage;
        Image touchButtonGenericActionResourceImage;
        Image touchButtonStartResourceImage;
        Image touchButtonUpResourceImage;
        Image touchButtonDownResourceImage;
        Image touchButtonTurnLeftResourceImage;
        Image touchButtonTurnRightResourceImage;
        Image touchButtonStrafeLeftResourceImage;
        Image touchButtonStrafeRightResourceImage;
        NullAnimationFactory nullAnimationFactory;
        ImageCompleteUtil imageCompleteUtil;
        if (this.isInitialized()) {
            return;
        }
        portion = 140;
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(this.toString());
        jtemp4 = jtemp5.append(JR_lit(" Loading: "));
        loadingString = jtemp4.toString();
        index = 0;
        progressCanvas = ProgressCanvasFactory_getInstance();
        jtemp7 = index; index++;
        progressCanvas.addPortion(portion, loadingString, jtemp7);
        touchButtonBlankResource = TouchButtonBlankResource_getInstance();
        touchButtonGenericActionResource = TouchButtonGenericActionResource_getInstance();
        touchButtonStartResource = TouchButtonStartResource_getInstance();
        touchButtonUpResource = TouchButtonUpResource_getInstance();
        touchButtonDownResource = TouchButtonDownResource_getInstance();
        touchButtonTurnLeftResource = TouchButtonTurnLeftResource_getInstance();
        touchButtonTurnRightResource = TouchButtonTurnRightResource_getInstance();
        touchButtonStrafeLeftResource = TouchButtonStrafeLeftResource_getInstance();
        touchButtonStrafeRightResource = TouchButtonStrafeRightResource_getInstance();
        touchButtonBlankResourceImage = imageCache.getWithKey(touchButtonBlankResource.RESOURCE);
        touchButtonGenericActionResourceImage = imageCache.getWithKey(touchButtonGenericActionResource.RESOURCE);
        touchButtonStartResourceImage = imageCache.getWithKey(touchButtonStartResource.RESOURCE);
        touchButtonUpResourceImage = imageCache.getWithKey(touchButtonUpResource.RESOURCE);
        touchButtonDownResourceImage = imageCache.getWithKey(touchButtonDownResource.RESOURCE);
        touchButtonTurnLeftResourceImage = imageCache.getWithKey(touchButtonTurnLeftResource.RESOURCE);
        touchButtonTurnRightResourceImage = imageCache.getWithKey(touchButtonTurnRightResource.RESOURCE);
        touchButtonStrafeLeftResourceImage = imageCache.getWithKey(touchButtonStrafeLeftResource.RESOURCE);
        touchButtonStrafeRightResourceImage = imageCache.getWithKey(touchButtonStrafeRightResource.RESOURCE);
        nullAnimationFactory = NullAnimationFactory_getFactoryInstance();
        jtemp9 = OperatingSystemFactory_getInstance();
        jtemp8 = jtemp9.getOperatingSystemInstance();
        if (jtemp8.isOverScan()) {
            jtemp10 = TouchButtonStartResource_getInstance();
            imageCache.getWithKey(jtemp10.HINT);
        }
        jtemp11 = index; index++;
        progressCanvas.addPortion(portion, loadingString, jtemp11);
        imageCompleteUtil = ImageCompleteUtil_getInstance();
        jtemp12 = index; index++;
        progressCanvas.addPortion(portion, loadingString, jtemp12);
        imageCompleteUtil.waitForImage(touchButtonBlankResourceImage, touchButtonBlankResource.RESOURCE);
        this.add(touchButtonBlankResource.RESOURCE, OneRowSpriteIndexedAnimationFactory_createFactory(touchButtonBlankResourceImage, AnimationBehaviorFactory_getInstance()));
        this.add(touchButtonBlankResource.HINT, nullAnimationFactory);
        jtemp13 = index; index++;
        progressCanvas.addPortion(portion, loadingString, jtemp13);
        imageCompleteUtil.waitForImage(touchButtonGenericActionResourceImage, touchButtonGenericActionResource.RESOURCE);
        this.add(touchButtonGenericActionResource.RESOURCE, OneRowSpriteIndexedAnimationFactory_createFactory(touchButtonGenericActionResourceImage, AnimationBehaviorFactory_getInstance()));
        this.add(touchButtonGenericActionResource.HINT, nullAnimationFactory);
        jtemp14 = index; index++;
        progressCanvas.addPortion(portion, loadingString, jtemp14);
        imageCompleteUtil.waitForImage(touchButtonStartResourceImage, touchButtonStartResource.RESOURCE);
        this.add(touchButtonStartResource.RESOURCE, OneRowSpriteIndexedAnimationFactory_createFactory(touchButtonStartResourceImage, AnimationBehaviorFactory_getInstance()));
        jtemp15 = index; index++;
        progressCanvas.addPortion(portion, loadingString, jtemp15);
        imageCompleteUtil.waitForImage(touchButtonUpResourceImage, touchButtonUpResource.RESOURCE);
        this.add(touchButtonUpResource.RESOURCE, OneRowSpriteIndexedAnimationFactory_createFactory(touchButtonUpResourceImage, AnimationBehaviorFactory_getInstance()));
        this.add(touchButtonUpResource.HINT, nullAnimationFactory);
        jtemp16 = index; index++;
        progressCanvas.addPortion(portion, loadingString, jtemp16);
        imageCompleteUtil.waitForImage(touchButtonDownResourceImage, touchButtonDownResource.RESOURCE);
        this.add(touchButtonDownResource.RESOURCE, OneRowSpriteIndexedAnimationFactory_createFactory(touchButtonDownResourceImage, AnimationBehaviorFactory_getInstance()));
        this.add(touchButtonDownResource.HINT, nullAnimationFactory);
        jtemp17 = index; index++;
        progressCanvas.addPortion(portion, loadingString, jtemp17);
        imageCompleteUtil.waitForImage(touchButtonTurnLeftResourceImage, touchButtonTurnLeftResource.RESOURCE);
        this.add(touchButtonTurnLeftResource.RESOURCE, OneRowSpriteIndexedAnimationFactory_createFactory(touchButtonTurnLeftResourceImage, AnimationBehaviorFactory_getInstance()));
        this.add(touchButtonTurnLeftResource.HINT, nullAnimationFactory);
        jtemp18 = index; index++;
        progressCanvas.addPortion(portion, loadingString, jtemp18);
        imageCompleteUtil.waitForImage(touchButtonTurnRightResourceImage, touchButtonTurnRightResource.RESOURCE);
        this.add(touchButtonTurnRightResource.RESOURCE, OneRowSpriteIndexedAnimationFactory_createFactory(touchButtonTurnRightResourceImage, AnimationBehaviorFactory_getInstance()));
        this.add(touchButtonTurnRightResource.HINT, nullAnimationFactory);
        jtemp19 = index; index++;
        progressCanvas.addPortion(portion, loadingString, jtemp19);
        imageCompleteUtil.waitForImage(touchButtonStrafeLeftResourceImage, touchButtonStrafeLeftResource.RESOURCE);
        this.add(touchButtonStrafeLeftResource.RESOURCE, OneRowSpriteIndexedAnimationFactory_createFactory(touchButtonStrafeLeftResourceImage, AnimationBehaviorFactory_getInstance()));
        this.add(touchButtonStrafeLeftResource.HINT, nullAnimationFactory);
        jtemp20 = index; index++;
        progressCanvas.addPortion(portion, loadingString, jtemp20);
        imageCompleteUtil.waitForImage(touchButtonStrafeRightResourceImage, touchButtonStrafeRightResource.RESOURCE);
        this.add(touchButtonStrafeRightResource.RESOURCE, OneRowSpriteIndexedAnimationFactory_createFactory(touchButtonStrafeRightResourceImage, AnimationBehaviorFactory_getInstance()));
        this.add(touchButtonStrafeRightResource.HINT, nullAnimationFactory);
        jtemp22 = OperatingSystemFactory_getInstance();
        jtemp21 = jtemp22.getOperatingSystemInstance();
        if (jtemp21.isOverScan()) {
            Image touchButtonStartHintResource;
            jtemp23 = TouchButtonStartResource_getInstance();
            touchButtonStartHintResource = imageCache.getWithKey(jtemp23.HINT);
            this.add(touchButtonStartResource.HINT, OneRowSpriteIndexedAnimationFactory_createFactory(touchButtonStartHintResource, AnimationBehaviorFactory_getInstance()));
        } else {
            this.add(touchButtonStartResource.HINT, nullAnimationFactory);
        }
        BaseResourceAnimationInterfaceFactoryInterfaceFactory::init(level);
   }
   virtual bool isLoadingLevel(int level)
   {
        ResourceLoadingLevelFactory resourceLoadingLevelFactory;
        resourceLoadingLevelFactory = ResourceLoadingLevelFactory_getInstance();
        if (level == resourceLoadingLevelFactory.LOAD_TOUCH.getLevel()) {
            return true;
        } else {
            return BaseResourceAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(level);
        }
   }
   virtual bool isFeature()
   {
      Features jtemp24;
      OpenGLFeatureFactory jtemp25;
        jtemp25 = OpenGLFeatureFactory_getInstance();
        jtemp24 = Features_getInstance();
        if (!jtemp24.isDefault(jtemp25.OPENGL)) {
            return true;
        } else {
            return false;
        }
   }
};


void TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_createFactory()
{
        return (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory { }).jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1(JR_lit("TouchButton Animations"));
}


