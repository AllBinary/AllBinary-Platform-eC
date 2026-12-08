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
// package org.allbinary.animation.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RotationAnimation"
import "LogUtil"
import "BaseImageAnimationFactory"
import "IndexedAnimation"
import "ScaleProperties"
import "AngleInfo"
import "AngleFactory"
import "CircularIndexUtil"
import "ImageCacheFactory"
import "ImageCache"
import "NullRotationAnimationFactory"
import "Graphics"
import "AnimationBehavior"
import "GL"
import "BasicColor"
import "CommonSeps"
import "Image"
import "StringMaker"

public class LazyImageRotationAnimation : RotationAnimation
{
public:
   LogUtil logUtil;
   int layoutIndex;
   int instanceId;
   BaseImageAnimationFactory animationInterfaceFactoryInterface;
   IndexedAnimation NULL_INDEX_ANIMATION;
   IndexedAnimation animation;
   ScaleProperties scaleProperties;

   void jfields_LazyImageRotationAnimation()
   {
    this.logUtil = LogUtil_getInstance();
    this.scaleProperties = (ScaleProperties_jclinit(), ScaleProperties_instance);
   }
   LazyImageRotationAnimation jinit_LazyImageRotationAnimation_5(int layoutIndex, int instanceId, ScaleProperties scaleProperties, BaseImageAnimationFactory animationInterfaceFactoryInterface, AnimationBehavior animationBehavior)
   {
      AngleFactory jtemp1;
      NullRotationAnimationFactory jtemp2;
      AngleFactory jtemp3;
      ImageCache jtemp4;
      ImageCache jtemp5;
      {
        ImageCache imageCache;
        jtemp1 = AngleFactory_getInstance();
        jinit_RotationAnimation_3(AngleInfo_getInstance1(jtemp1.QUARTER_TOTAL_ANGLE), CircularIndexUtil_createInstance(4), animationBehavior);
        jfields_LazyImageRotationAnimation();
        this.layoutIndex = layoutIndex;
        this.instanceId = instanceId;
        this.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface;
        imageCache = ImageCacheFactory_getInstance();
        imageCache.add(this);
        this.scaleProperties = scaleProperties;
        jtemp2 = NullRotationAnimationFactory_getFactoryInstance();
        this.NULL_INDEX_ANIMATION = ((IndexedAnimation)(jtemp2.getInstance1(0)));
        public class LazyImageRotationAnimation_ActualRotationAnimation : RotationAnimation
{
public:
   LazyImageRotationAnimation lazyImageRotationAnimation;
   int index;
   LazyImageRotationAnimation_ActualRotationAnimation jinit_LazyImageRotationAnimation_ActualRotationAnimation_1(LazyImageRotationAnimation lazyImageRotationAnimation)
   {
      AngleFactory jtemp3;
      {
                jtemp3 = AngleFactory_getInstance();
                jinit_RotationAnimation_3(AngleInfo_getInstance1(jtemp3.QUARTER_TOTAL_ANGLE), CircularIndexUtil_createInstance(4), this.animationBehavior);
                this.lazyImageRotationAnimation = lazyImageRotationAnimation;
      }
      return this;
   }
   virtual void setFrame(int index)
   {
                this.index = index;
   }
   virtual int getFrame()
   {
                return this.index;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
      ImageCache jtemp4;
                {
                    JR_Frame jtry1;
                    Throwable jrethrow1 = null;
                    JR_push(&jtry1);
                    if (setjmp(jtry1.buf) == 0) {
                    jtemp4 = ImageCacheFactory_getInstance();
                    jtemp4.insertFirst(this);
                    this.lazyImageRotationAnimation.animation = this.lazyImageRotationAnimation.NULL_INDEX_ANIMATION;
                    JR_pop(&jtry1);
                    } else {
                    Throwable jcaught1 = jtry1.exception;
                    if (JR_isA(jcaught1, class(Exception))) {
                    Exception e = (Exception)jcaught1;
                    LogUtil logUtil;
                    logUtil = LogUtil_getInstance();
                    logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
                    }
                    else jrethrow1 = jcaught1;
                    }
                    if (jrethrow1 != null) JR_throw(jrethrow1);
                }
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
      ImageCache jtemp5;
                {
                    JR_Frame jtry2;
                    Throwable jrethrow2 = null;
                    JR_push(&jtry2);
                    if (setjmp(jtry2.buf) == 0) {
                    jtemp5 = ImageCacheFactory_getInstance();
                    jtemp5.insertFirst(this);
                    this.lazyImageRotationAnimation.animation = this.lazyImageRotationAnimation.NULL_INDEX_ANIMATION;
                    JR_pop(&jtry2);
                    } else {
                    Throwable jcaught2 = jtry2.exception;
                    if (JR_isA(jcaught2, class(Exception))) {
                    Exception e = (Exception)jcaught2;
                    LogUtil logUtil;
                    logUtil = LogUtil_getInstance();
                    logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
                    }
                    else jrethrow2 = jcaught2;
                    }
                    if (jrethrow2 != null) JR_throw(jrethrow2);
                }
   }
};


void LazyImageRotationAnimation_ActualRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

        this.animation = (LazyImageRotationAnimation_ActualRotationAnimation { }).jinit_LazyImageRotationAnimation_ActualRotationAnimation_1(this);
      }
      return this;
   }
   virtual void setRealAnimation()
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            IndexedAnimation animation;
            animation = this.animation;
            this.animationInterfaceFactoryInterface.setInitialScale(this.scaleProperties);
            this.animation = ((IndexedAnimation)(this.animationInterfaceFactoryInterface.getInstance1(this.instanceId)));
            this.animation.setState(animation);
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, (LazyImageRotationAnimation_jclinit(), LazyImageRotationAnimation_SET_REAL_ANIMATION), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void setScale(float scaleX, float scaleY)
   {
        this.animation.setScale(scaleX, scaleY);
   }
   virtual AnimationBehavior getAnimationBehavior()
   {
        return this.animation.getAnimationBehavior();
   }
   virtual void set_(JObject gl)
   {
        this.animation.set_(gl);
   }
   virtual void setAlpha(int alpha)
   {
        this.animation.setAlpha(alpha);
   }
   virtual void setDx(int dx)
   {
        this.animation.setDx(dx);
   }
   virtual void setDy(int dy)
   {
        this.animation.setDy(dy);
   }
   virtual void setMaxScale(float maxScaleX, float maxScaleY)
   {
        this.animation.setMaxScale(maxScaleX, maxScaleY);
   }
   virtual void nextRotation()
   {
        RotationAnimation rotationAnimation;
        rotationAnimation = (((RotationAnimation)(this.animation)));
        rotationAnimation.nextRotation();
   }
   virtual void previousRotation()
   {
        RotationAnimation rotationAnimation;
        rotationAnimation = (((RotationAnimation)(this.animation)));
        rotationAnimation.previousRotation();
   }
   virtual void nextRotationX()
   {
        RotationAnimation rotationAnimation;
        rotationAnimation = (((RotationAnimation)(this.animation)));
        rotationAnimation.nextRotationX();
   }
   virtual void previousRotationX()
   {
        RotationAnimation rotationAnimation;
        rotationAnimation = (((RotationAnimation)(this.animation)));
        rotationAnimation.previousRotationX();
   }
   virtual void nextRotationZ()
   {
        RotationAnimation rotationAnimation;
        rotationAnimation = (((RotationAnimation)(this.animation)));
        rotationAnimation.nextRotationZ();
   }
   virtual void previousRotationZ()
   {
        RotationAnimation rotationAnimation;
        rotationAnimation = (((RotationAnimation)(this.animation)));
        rotationAnimation.previousRotationZ();
   }
   virtual void changeBasicColor(BasicColor basicColor)
   {
        this.animation.changeBasicColor(basicColor);
   }
   virtual BasicColor getBasicColorP()
   {
        return this.animation.getBasicColorP();
   }
   virtual BasicColor getChangeBasicColor()
   {
        return this.animation.getChangeBasicColor();
   }
   virtual int getChangeColor()
   {
        return this.animation.getChangeColor();
   }
   virtual int getColor()
   {
        return this.animation.getColor();
   }
   virtual int getDx()
   {
        return this.animation.getDx();
   }
   virtual int getDy()
   {
        return this.animation.getDy();
   }
   virtual bool isThreed()
   {
        return this.animation.isThreed();
   }
   virtual void nextFrame()
   {
        this.animation.nextFrame();
   }
   virtual void reset()
   {
        this.animation.reset();
   }
   virtual void setFrame(int index)
   {
        this.animation.setFrame(index);
   }
   virtual int getFrame()
   {
        return this.animation.getFrame();
   }
   virtual int getAnimationSize()
   {
        return this.animation.getAnimationSize();
   }
   virtual int getSize()
   {
        return this.animation.getSize();
   }
   virtual void previousFrame()
   {
        this.animation.previousFrame();
   }
   virtual bool isLastFrame()
   {
        return this.animation.isLastFrame();
   }
   virtual void setSequence(int * sequence)
   {
        this.animation.setSequence((void *)(sequence));
   }
   virtual int * getSequence()
   {
        return this.animation.getSequence();
   }
   virtual int getWidth()
   {
        return this.animation.getWidth();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            this.animation.paintXY(graphics, x, y);
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            this.animation.paintThreedXYZ(graphics, x, y, z);
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString toString()
   {
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
        CommonSeps commonSeps;
        Image image;
        commonSeps = CommonSeps_getInstance();
        image = this.animationInterfaceFactoryInterface.getImage();
        jtemp13 = (StringMaker { }).jinit_StringMaker_0();
        jtemp12 = jtemp13.append(RotationAnimation::toString());
        jtemp11 = jtemp12.append(commonSeps.SPACE);
        jtemp10 = jtemp11.append(image.getName());
        jtemp9 = jtemp10.append(commonSeps.SPACE);
        jtemp8 = jtemp9.appendint(((int) image.getWidth()));
        jtemp7 = jtemp8.append(commonSeps.SPACE);
        jtemp6 = jtemp7.appendint(image.getHeight());
        return jtemp6.toString();
   }
};

JString LazyImageRotationAnimation_SET_REAL_ANIMATION;

void LazyImageRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LazyImageRotationAnimation_SET_REAL_ANIMATION = JR_lit("setRealAnimation");
}


