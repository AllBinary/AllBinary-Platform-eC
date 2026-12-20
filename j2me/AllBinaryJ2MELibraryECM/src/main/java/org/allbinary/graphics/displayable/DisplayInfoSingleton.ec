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
// package org.allbinary.graphics.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonLabels"
import "CommonSeps"
import "CommonStrings"
import "BaseScalable"
import "AndroidUtil"
import "StringMaker"
import "OperatingSystemFactory"
import "GenericOperatingSystem"
import "SWTJOGLProcessor"
import "DisplayChangeEvent"
import "BasicArrayListD"
import "BasicArrayList"
import "PreLogUtil"
import "DisplayChangeEventHandler"
import "LastDisplayChangeEventHandler"
import "Features"
import "OpenGLFeatureFactory"
import "Displayable"
import "ScalableListener"

public class DisplayInfoSingleton : JObject
{
public:
   LogUtil logUtil;
   CommonLabels commonLabels;
   CommonSeps commonSeps;
   CommonStrings commonStrings;
   JString ORIENTATION;
   JString ADJUSTING_FOR_SCALING_IN_PORTRAIT;
   JString ADJUSTING_FOR_SCALING_IN_LANDSCAPE;
   int * last;
   int * lastHalf;
   int * full;
   int top;
   int left;
   int xOffset;
   int yOffset;
   float scaleLargestTo;
   int WIDTH;
   int HEIGHT;
   int CUSTOM_WIDTH;
   int CUSTOM_HEIGHT;
   BaseScalable scalableListener;
   float displayRatio;
   float ratio;
   JString SET_LAST_SIZE_METHOD_NAME;
   JString FULL_WIDTH;
   JString FULL_HEIGHT;
   JString LAST_WIDTH;
   JString LAST_HEIGHT;
   JString PORTRAIT;
   JString LANDSCAPE;
   DisplayChangeEvent displayChangeEvent;
   JString FIRE_METHOD_NAME;
   JString REASON;
   JString UPDATE_FROM_ORIENTATION_CHANGE;
   BasicArrayList list;
   JString DISPLAY_INFO;
   JString FULL;
   JString LAST;
   JString LAST_HALF;

   void jfields_DisplayInfoSingleton()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonLabels = CommonLabels_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.ORIENTATION = JR_lit("ORIENTATION");
    this.ADJUSTING_FOR_SCALING_IN_PORTRAIT = JR_lit("Adjusting for Scaling in portrait display ratio: ");
    this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE = JR_lit("Adjusting for Scaling in landscape display ratio: ");
    this.last = ((int *) JR_newArray(sizeof(int), 4));
    this.lastHalf = ((int *) JR_newArray(sizeof(int), 4));
    this.full = ((int *) JR_newArray(sizeof(int), 4));
    this.WIDTH = 0;
    this.HEIGHT = 1;
    this.CUSTOM_WIDTH = 2;
    this.CUSTOM_HEIGHT = 3;
    this.scalableListener = (BaseScalable { }).jinit_BaseScalable_0();
    this.ratio = 1.0f;
    this.SET_LAST_SIZE_METHOD_NAME = JR_lit("setLastSize");
    this.FULL_WIDTH = JR_lit(" FullWidth: ");
    this.FULL_HEIGHT = JR_lit(" FullHeight: ");
    this.LAST_WIDTH = JR_lit("LastWidth: ");
    this.LAST_HEIGHT = JR_lit(" LastHeight: ");
    this.PORTRAIT = JR_lit("Portrait");
    this.LANDSCAPE = JR_lit("Landscape");
    this.displayChangeEvent = (DisplayChangeEvent { }).jinit_DisplayChangeEvent_1(this);
    this.FIRE_METHOD_NAME = JR_lit("fire");
    this.REASON = JR_lit("reason: ");
    this.UPDATE_FROM_ORIENTATION_CHANGE = JR_lit("Updating from Orientation Change ");
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.DISPLAY_INFO = JR_lit("Display Info: ");
    this.FULL = JR_lit("full");
    this.LAST = JR_lit("last");
    this.LAST_HALF = JR_lit("lastHalf");
   }
   DisplayInfoSingleton jinit_DisplayInfoSingleton_0()
   {
      jinit_JObject_0();
      jfields_DisplayInfoSingleton();
      {
        int size;
        size = JR_len(this.last);
        { int index; for (index = 0; index < size; index++) {
            this.last[JR_index((void *)(this.last), index)] = 0;
            this.lastHalf[JR_index((void *)(this.lastHalf), index)] = 0;
            this.full[JR_index((void *)(this.full), index)] = 0;
        } }
        if (AndroidUtil_isAndroid()) {
            this.scaleLargestTo = 640.0f;
        } else {
            this.scaleLargestTo = 1080.0f;
        }
      }
      return this;
   }
   virtual int * getLastHalf()
   {
        return this.lastHalf;
   }
   virtual int * getLast()
   {
        return this.last;
   }
   virtual int * getFull()
   {
        return this.full;
   }
   virtual float getScaleLargestTo()
   {
        return this.scaleLargestTo;
   }
   virtual void setScaleLargestTo(int scaleLargestTo)
   {
        this.scaleLargestTo = ((float) scaleLargestTo);
   }
   virtual void setLastSize(int aLastWidth, int aLastHeight, JString reason)
   {
        if (this.full[JR_index((void *)(this.full), this.WIDTH)] != aLastWidth || this.full[JR_index((void *)(this.full), this.HEIGHT)] != aLastHeight) {
            this.setLastSizeForce(aLastWidth, aLastHeight, reason);
        }
   }
   void setLastSizeForce(int aLastWidth, int aLastHeight, JString reason)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      CommonLabels jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      OperatingSystemFactory jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      SWTJOGLProcessor jtemp18;
        StringMaker stringMaker;
        int aFullWidth;
        int aFullHeight;
        GenericOperatingSystem operatingSystemInterface;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        jtemp3 = CommonLabels_getInstance();
        jtemp2 = stringMaker.append(jtemp3.START_LABEL);
        jtemp1 = jtemp2.append(reason);
        this.logUtil.putF(jtemp1.toString(), this, this.SET_LAST_SIZE_METHOD_NAME);
        aFullWidth = aLastWidth;
        aFullHeight = aLastHeight;
        stringMaker.delete_(0, stringMaker.length());
        jtemp8 = stringMaker.append(this.FULL_WIDTH);
        jtemp7 = jtemp8.appendint(aFullWidth);
        jtemp6 = jtemp7.append(this.FULL_HEIGHT);
        jtemp5 = jtemp6.appendint(aFullHeight);
        jtemp4 = jtemp5.append(this.toString());
        this.logUtil.putF(jtemp4.toString(), this, this.SET_LAST_SIZE_METHOD_NAME);
        jtemp9 = OperatingSystemFactory_getInstance();
        operatingSystemInterface = jtemp9.getOperatingSystemInstance();
        if (operatingSystemInterface.isOverScan()) {
            aLastWidth = aLastWidth * operatingSystemInterface.getOverScanXPercent() / 100;
            aLastHeight = aLastHeight * operatingSystemInterface.getOverScanYPercent() / 100;
        }
        if (operatingSystemInterface.isScalable()) {
            if (this.isPortraitWH(aLastWidth, aLastHeight)) {
                if (((float) aLastHeight) > this.scaleLargestTo) {
                    this.displayRatio = this.scaleLargestTo / ((float) aLastHeight);
                    this.ratio = ((float) aLastHeight) / this.scaleLargestTo;
                    stringMaker.delete_(0, stringMaker.length());
                    jtemp13 = stringMaker.append(this.ADJUSTING_FOR_SCALING_IN_PORTRAIT);
                    jtemp12 = jtemp13.appendfloat(this.displayRatio);
                    this.logUtil.putF(jtemp12.toString(), this, this.SET_LAST_SIZE_METHOD_NAME);
                    aLastWidth = ((int) (((float) aLastWidth) * this.displayRatio));
                    aLastHeight = ((int) (((float) aLastHeight) * this.displayRatio));
                    this.scalableListener.scale(this.ratio);
                } else {
                    this.ratio = 1.0f;
                    this.scalableListener.scale(this.ratio);
                }
            } else {
                if (((float) aLastWidth) > this.scaleLargestTo) {
                    this.displayRatio = this.scaleLargestTo / ((float) aLastWidth);
                    this.ratio = ((float) aLastWidth) / this.scaleLargestTo;
                    stringMaker.delete_(0, stringMaker.length());
                    jtemp11 = stringMaker.append(this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE);
                    jtemp10 = jtemp11.appendfloat(this.displayRatio);
                    this.logUtil.putF(jtemp10.toString(), this, this.SET_LAST_SIZE_METHOD_NAME);
                    aLastWidth = ((int) (((float) aLastWidth) * this.displayRatio));
                    aLastHeight = ((int) (((float) aLastHeight) * this.displayRatio));
                    this.scalableListener.scale(this.ratio);
                } else {
                    this.ratio = 1.0f;
                    this.scalableListener.scale(this.ratio);
                }
            }
        }
        stringMaker.delete_(0, stringMaker.length());
        jtemp17 = stringMaker.append(this.LAST_WIDTH);
        jtemp16 = jtemp17.appendint(aLastWidth);
        jtemp15 = jtemp16.append(this.LAST_HEIGHT);
        jtemp14 = jtemp15.appendint(aLastHeight);
        this.logUtil.putF(jtemp14.toString(), this, this.SET_LAST_SIZE_METHOD_NAME);
        this.xOffset = aFullWidth - aLastWidth;
        this.yOffset = aFullHeight - aLastHeight;
        this.left = this.scalableListener.getLeft(this.xOffset);
        this.top = this.scalableListener.getTop(this.yOffset);
        this.full[JR_index((void *)(this.full), this.WIDTH)] = aFullWidth;
        this.full[JR_index((void *)(this.full), this.HEIGHT)] = aFullHeight;
        this.last[JR_index((void *)(this.last), this.WIDTH)] = aLastWidth;
        this.lastHalf[JR_index((void *)(this.lastHalf), this.WIDTH)] = (this.last[JR_index((void *)(this.last), this.WIDTH)] >> 1);
        this.last[JR_index((void *)(this.last), this.HEIGHT)] = aLastHeight;
        this.lastHalf[JR_index((void *)(this.lastHalf), this.HEIGHT)] = (this.last[JR_index((void *)(this.last), this.HEIGHT)] >> 1);
        jtemp18 = SWTJOGLProcessor_getInstance();
        jtemp18.setCustom(aLastWidth, aLastHeight, this.ratio);
        this.add(this.SET_LAST_SIZE_METHOD_NAME);
   }
   virtual bool isPortraitWH(int lastWidth, int lastHeight)
   {
        if (lastHeight > lastWidth) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isPortrait()
   {
        return this.isPortraitWH(this.last[JR_index((void *)(this.last), this.WIDTH)], this.last[JR_index((void *)(this.last), this.HEIGHT)]);
   }
   virtual void add(JString reason)
   {
      StringMaker jtemp19;
      StringMaker jtemp20;
        StringMaker stringMaker;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        jtemp20 = stringMaker.append(this.REASON);
        jtemp19 = jtemp20.append(reason);
        this.logUtil.putF(jtemp19.toString(), this, this.FIRE_METHOD_NAME);
        stringMaker.delete_(0, stringMaker.length());
        this.logUtil.putF(this.toStringAppend(stringMaker), this, this.FIRE_METHOD_NAME);
        this.list.add(reason);
   }
   virtual void process()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.list.size() > 0) {
                this.processForced();
            }
            this.list.clear();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            PreLogUtil_putOE(this.commonStrings.EXCEPTION, this, this.FIRE_METHOD_NAME, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void processForced()
   {
      DisplayChangeEventHandler jtemp21;
      LastDisplayChangeEventHandler jtemp22;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            SWTJOGLProcessor swtJOGLProcessor;
            swtJOGLProcessor = SWTJOGLProcessor_getInstance();
            swtJOGLProcessor.clear();
            jtemp21 = DisplayChangeEventHandler_getInstance();
            jtemp21.fireEvent(this.displayChangeEvent);
            jtemp22 = LastDisplayChangeEventHandler_getInstance();
            jtemp22.fireEvent(this.displayChangeEvent);
            swtJOGLProcessor.onSurfaceChanged();
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            PreLogUtil_putOE(this.commonStrings.EXCEPTION, this, this.FIRE_METHOD_NAME, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void update(Displayable displayable, JString reason)
   {
      StringMaker jtemp23;
      StringMaker jtemp24;
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
      StringMaker jtemp28;
      StringMaker jtemp29;
      StringMaker jtemp30;
      CommonLabels jtemp31;
      StringMaker jtemp32;
      OperatingSystemFactory jtemp33;
      StringMaker jtemp34;
      StringMaker jtemp35;
      StringMaker jtemp36;
      StringMaker jtemp37;
      StringMaker jtemp38;
      StringMaker jtemp39;
      StringMaker jtemp40;
      StringMaker jtemp41;
      StringMaker jtemp42;
      SWTJOGLProcessor jtemp43;
        int aLastWidth;
        int aLastHeight;
        int aFullWidth;
        int aFullHeight;
        StringMaker stringMaker;
        aLastWidth = displayable.getWidth_0();
        aLastHeight = displayable.getHeight_0();
        aFullWidth = aLastWidth;
        aFullHeight = aLastHeight;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        jtemp31 = CommonLabels_getInstance();
        jtemp30 = stringMaker.append(jtemp31.START_LABEL);
        jtemp29 = jtemp30.append(reason);
        jtemp28 = jtemp29.append(this.LAST_WIDTH);
        jtemp27 = jtemp28.appendint(aLastWidth);
        jtemp26 = jtemp27.append(this.LAST_HEIGHT);
        jtemp25 = jtemp26.appendint(aLastHeight);
        jtemp24 = jtemp25.append(this.commonSeps.SPACE);
        jtemp23 = jtemp24.append(this.toString());
        this.logUtil.putF(jtemp23.toString(), this, this.commonStrings.UPDATE);
        if (aLastWidth > 0 && aLastHeight > 0) {
            Features features;
            OpenGLFeatureFactory openGLFeatureFactory;
            features = Features_getInstance();
            openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
            if (!features.isDefault(openGLFeatureFactory.OPENGL) || this.last[JR_index((void *)(this.last), this.WIDTH)] != aLastWidth || this.last[JR_index((void *)(this.last), this.HEIGHT)] != aLastHeight) {
                GenericOperatingSystem operatingSystemInterface;
                stringMaker.delete_(0, stringMaker.length());
                jtemp32 = stringMaker.append(this.UPDATE_FROM_ORIENTATION_CHANGE);
                this.logUtil.putF(jtemp32.toString(), this, this.commonStrings.UPDATE);
                jtemp33 = OperatingSystemFactory_getInstance();
                operatingSystemInterface = jtemp33.getOperatingSystemInstance();
                if (operatingSystemInterface.isOverScan()) {
                    aLastWidth = aLastWidth * operatingSystemInterface.getOverScanXPercent() / 100;
                    aLastHeight = aLastHeight * operatingSystemInterface.getOverScanYPercent() / 100;
                }
                if (operatingSystemInterface.isScalable()) {
                    if (this.isPortraitWH(aLastWidth, aLastHeight)) {
                        if (((float) aLastHeight) > this.scaleLargestTo) {
                            this.displayRatio = this.scaleLargestTo / ((float) aLastHeight);
                            this.ratio = ((float) aLastHeight) / this.scaleLargestTo;
                            stringMaker.delete_(0, stringMaker.length());
                            jtemp37 = stringMaker.append(this.ADJUSTING_FOR_SCALING_IN_PORTRAIT);
                            jtemp36 = jtemp37.appendfloat(this.displayRatio);
                            this.logUtil.putF(jtemp36.toString(), this, this.commonStrings.UPDATE);
                            aLastWidth = ((int) (((float) aLastWidth) * this.displayRatio));
                            aLastHeight = ((int) (((float) aLastHeight) * this.displayRatio));
                            this.scalableListener.scale(this.ratio);
                        } else {
                            this.ratio = 1.0f;
                            this.scalableListener.scale(this.ratio);
                        }
                    } else {
                        if (((float) aLastWidth) > this.scaleLargestTo) {
                            this.displayRatio = this.scaleLargestTo / ((float) aLastWidth);
                            this.ratio = ((float) aLastWidth) / this.scaleLargestTo;
                            stringMaker.delete_(0, stringMaker.length());
                            jtemp35 = stringMaker.append(this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE);
                            jtemp34 = jtemp35.appendfloat(this.displayRatio);
                            this.logUtil.putF(jtemp34.toString(), this, this.commonStrings.UPDATE);
                            aLastWidth = ((int) (((float) aLastWidth) * this.displayRatio));
                            aLastHeight = ((int) (((float) aLastHeight) * this.displayRatio));
                            this.scalableListener.scale(this.ratio);
                        } else {
                            this.ratio = 1.0f;
                            this.scalableListener.scale(this.ratio);
                        }
                    }
                }
                stringMaker.delete_(0, stringMaker.length());
                jtemp42 = stringMaker.append(this.UPDATE_FROM_ORIENTATION_CHANGE);
                jtemp41 = jtemp42.append(this.LAST_WIDTH);
                jtemp40 = jtemp41.appendint(aLastWidth);
                jtemp39 = jtemp40.append(this.LAST_HEIGHT);
                jtemp38 = jtemp39.appendint(aLastHeight);
                this.logUtil.putF(jtemp38.toString(), this, this.commonStrings.UPDATE);
                this.xOffset = aFullWidth - aLastWidth;
                this.yOffset = aFullHeight - aLastHeight;
                this.left = this.scalableListener.getLeft(this.xOffset);
                this.top = this.scalableListener.getTop(this.yOffset);
                this.full[JR_index((void *)(this.full), this.WIDTH)] = aFullWidth;
                this.full[JR_index((void *)(this.full), this.HEIGHT)] = aFullHeight;
                this.last[JR_index((void *)(this.last), this.WIDTH)] = aLastWidth;
                this.lastHalf[JR_index((void *)(this.lastHalf), this.WIDTH)] = (this.last[JR_index((void *)(this.last), this.WIDTH)] >> 1);
                this.last[JR_index((void *)(this.last), this.HEIGHT)] = aLastHeight;
                this.lastHalf[JR_index((void *)(this.lastHalf), this.HEIGHT)] = (this.last[JR_index((void *)(this.last), this.HEIGHT)] >> 1);
                jtemp43 = SWTJOGLProcessor_getInstance();
                jtemp43.setCustom(aLastWidth, aLastHeight, this.ratio);
                this.add(this.commonStrings.UPDATE);
            }
        }
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        return this.toStringAppend(stringBuffer);
   }
   virtual JString toStringAppend(StringMaker stringBuffer)
   {
        stringBuffer.append(this.DISPLAY_INFO);
        stringBuffer.append(this.FULL);
        stringBuffer.append(this.commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.full[JR_index((void *)(this.full), this.WIDTH)]);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.FULL);
        stringBuffer.append(this.commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.full[JR_index((void *)(this.full), this.HEIGHT)]);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.LAST);
        stringBuffer.append(this.commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.last[JR_index((void *)(this.last), this.WIDTH)]);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.LAST);
        stringBuffer.append(this.commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.last[JR_index((void *)(this.last), this.HEIGHT)]);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.LAST_HALF);
        stringBuffer.append(this.commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.lastHalf[JR_index((void *)(this.lastHalf), this.WIDTH)]);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.LAST_HALF);
        stringBuffer.append(this.commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.lastHalf[JR_index((void *)(this.lastHalf), this.HEIGHT)]);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append((this.isPortrait() ? this.PORTRAIT : this.LANDSCAPE));
        return stringBuffer.toString();
   }
   virtual int getTop()
   {
        return this.top;
   }
   virtual int getLeft()
   {
        return this.left;
   }
   virtual int getLastWidth()
   {
        return this.last[JR_index((void *)(this.last), this.WIDTH)];
   }
   virtual int getLastHeight()
   {
        return this.last[JR_index((void *)(this.last), this.HEIGHT)];
   }
   virtual int getLastHalfWidth()
   {
        return this.lastHalf[JR_index((void *)(this.lastHalf), this.WIDTH)];
   }
   virtual int getLastHalfHeight()
   {
        return this.lastHalf[JR_index((void *)(this.lastHalf), this.HEIGHT)];
   }
   virtual int getCustomLastWidth()
   {
        return this.last[JR_index((void *)(this.last), this.CUSTOM_WIDTH)];
   }
   virtual int getCustomLastHeight()
   {
        return this.last[JR_index((void *)(this.last), this.CUSTOM_HEIGHT)];
   }
   virtual int getRawLastWidth()
   {
        return this.last[JR_index((void *)(this.last), this.WIDTH)];
   }
   virtual int getRawLastHeight()
   {
        return this.last[JR_index((void *)(this.last), this.HEIGHT)];
   }
   virtual void setCustom(int width, int height)
   {
        this.last[JR_index((void *)(this.last), this.CUSTOM_WIDTH)] = width;
        this.lastHalf[JR_index((void *)(this.lastHalf), this.CUSTOM_WIDTH)] = (this.last[JR_index((void *)(this.last), this.CUSTOM_WIDTH)] >> 1);
        this.last[JR_index((void *)(this.last), this.CUSTOM_HEIGHT)] = height;
        this.lastHalf[JR_index((void *)(this.lastHalf), this.CUSTOM_HEIGHT)] = (this.last[JR_index((void *)(this.last), this.CUSTOM_HEIGHT)] >> 1);
   }
   virtual void setScalableListener(BaseScalable scalableListener)
   {
        this.scalableListener = scalableListener;
   }
   virtual JObject getScalableListener()
   {
        return this.scalableListener;
   }
   virtual float getRatio()
   {
        return this.ratio;
   }
   virtual float getDisplayRatio()
   {
        return this.displayRatio;
   }
   virtual void setOffset(int left, int top)
   {
        this.left = left;
   }
   virtual int getxOffset()
   {
        return this.xOffset;
   }
   virtual int getyOffset()
   {
        return this.yOffset;
   }
};

DisplayInfoSingleton DisplayInfoSingleton_SINGLETON;

void DisplayInfoSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DisplayInfoSingleton_SINGLETON = (DisplayInfoSingleton { }).jinit_DisplayInfoSingleton_0();
}

DisplayInfoSingleton DisplayInfoSingleton_getInstance()
{
        return (DisplayInfoSingleton_jclinit(), DisplayInfoSingleton_SINGLETON);
}


