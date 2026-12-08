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
// package org.allbinary.graphics.canvas.transition.progress
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ProgressCanvas"
import "DisplayChangeEventListener"
import "NullRunnable"
import "ARunnable"
import "AndroidUtil"
import "Activity"
import "Image"
import "NullImage"
import "NullAnimationFactory"
import "Animation"
import "DisplayChangeEventHandler"
import "BasicColor"
import "ResourceUtil"
import "GameFeatureImageCacheFactory"
import "ImageCacheFactory"
import "ShowTitleProgressBarRunnable"
import "DismissTitleProgressBarRunnable"
import "TitleProgressBarSetProgressRunnable"
import "TitleProgressBarPortionSetProgressRunnable"
import "DisplayInfoSingleton"
import "ImageAnimation"
import "AnimationBehavior"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "ExceptionUtil"
import "DisplayChangeEvent"
import "Features"
import "MainFeatureFactory"
import "ImageScaleUtil"
import "PreResourceImageUtil"
import "Graphics"

public class AndroidBasicTitleProgressBar : ProgressCanvas
{
public:
   ARunnable showTitleProgressBarRunnable;
   ARunnable dismissTitleProgressBarRunnable;
   ARunnable titleProgressDialogPortionSetProgressRunnable;
   ARunnable titleProgressDialogSetProgressRunnable;
   Activity midletActivity;
   int portion;
   Image * IMAGE;
   Image image;
   Animation animation;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DisplayChangeEventListener") || !strcmp(jname, "EventListenerInterface") || ProgressCanvas::jimplements(jname);
   }

   void jfields_AndroidBasicTitleProgressBar()
   {
      NullAnimationFactory jtemp1;
    this.showTitleProgressBarRunnable = NullRunnable_getInstance();
    this.dismissTitleProgressBarRunnable = NullRunnable_getInstance();
    this.titleProgressDialogPortionSetProgressRunnable = NullRunnable_getInstance();
    this.titleProgressDialogSetProgressRunnable = NullRunnable_getInstance();
    this.midletActivity = AndroidUtil_NULL_ACTIVITY;
    this.portion = 0;
    this.IMAGE = ((Image *) JR_newArray(sizeof(Image), 4));
    this.image = (NullImage_jclinit(), NullImage_NULL_IMAGE);
    jtemp1 = NullAnimationFactory_getFactoryInstance();
    this.animation = jtemp1.getInstance1(0);
   }
   AndroidBasicTitleProgressBar jinit_AndroidBasicTitleProgressBar_3(JString title, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      DisplayChangeEventHandler jtemp2;
      {
        int size;
        jinit_ProgressCanvas_3(title, backgroundBasicColor, foregroundBasicColor);
        jfields_AndroidBasicTitleProgressBar();
        this.init_0();
        jtemp2 = DisplayChangeEventHandler_getInstance();
        jtemp2.addListenerInterface(this);
        size = JR_len(this.IMAGE);
        { int index; for (index = 0; index < size; index++) {
            this.IMAGE[index] = (NullImage_jclinit(), NullImage_NULL_IMAGE);
        } }
      }
      return this;
   }
   void init_0()
   {
      ResourceUtil jtemp3;
      ImageCache jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (AndroidBasicTitleProgressBar_background != 0) {
                jtemp3 = ResourceUtil_getInstance();
                jtemp3.addResource((AndroidBasicTitleProgressBar_jclinit(), AndroidBasicTitleProgressBar_RESOURCE), (Integer { }).jinit_Integer_1(AndroidBasicTitleProgressBar_background));
                GameFeatureImageCacheFactory_init();
                jtemp4 = ImageCacheFactory_getInstance();
                this.image = jtemp4.getWithKey((AndroidBasicTitleProgressBar_jclinit(), AndroidBasicTitleProgressBar_RESOURCE));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void initActivity(Activity activity)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            if (this.midletActivity != activity) {
                this.midletActivity = activity;
                this.showTitleProgressBarRunnable = (ShowTitleProgressBarRunnable { }).jinit_ShowTitleProgressBarRunnable_2(this.midletActivity, this);
                this.dismissTitleProgressBarRunnable = (DismissTitleProgressBarRunnable { }).jinit_DismissTitleProgressBarRunnable_2(this.midletActivity, this);
                this.titleProgressDialogSetProgressRunnable = (TitleProgressBarSetProgressRunnable { }).jinit_TitleProgressBarSetProgressRunnable_2(this.midletActivity, this);
                this.titleProgressDialogPortionSetProgressRunnable = (TitleProgressBarPortionSetProgressRunnable { }).jinit_TitleProgressBarPortionSetProgressRunnable_2(this.midletActivity, this);
                this.loadProgressImages();
            }
            this.updateCurrent();
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void updateCurrent()
   {
      NullAnimationFactory jtemp5;
      NullAnimationFactory jtemp6;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            if (!this.isBackground()) {
                jtemp6 = NullAnimationFactory_getFactoryInstance();
                this.animation = jtemp6.getInstance1(0);
            } else if (AndroidBasicTitleProgressBar_background != 0) {
                DisplayInfoSingleton displayInfo;
                Image currentImage;
                displayInfo = DisplayInfoSingleton_getInstance();
                currentImage = null;
                if (displayInfo.isPortrait()) {
                    currentImage = this.getImage(0);
                } else {
                    currentImage = this.getImage(2);
                }
                if (currentImage == null) {
                    jtemp5 = NullAnimationFactory_getFactoryInstance();
                    this.animation = jtemp5.getInstance1(0);
                } else {
                    this.animation = (ImageAnimation { }).jinit_ImageAnimation_2(currentImage, AnimationBehavior_getInstance());
                }
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp7;
        jtemp7 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp7.PERFORMANCE_MESSAGE, this);
   }
   virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
   {
      ExceptionUtil jtemp8;
      NullAnimationFactory jtemp9;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            this.loadProgressImages();
            this.updateCurrent();
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp8 = ExceptionUtil_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(this.commonStrings.EXCEPTION_LABEL), JR_ofString(jtemp8.getStackTrace(e))), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT);
            jtemp9 = NullAnimationFactory_getFactoryInstance();
            this.animation = jtemp9.getInstance1(0);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   void loadProgressImages()
   {
      ExceptionUtil jtemp10;
      NullAnimationFactory jtemp11;
      ExceptionUtil jtemp12;
      NullAnimationFactory jtemp13;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            DisplayInfoSingleton displayInfo;
            int lastWidth;
            int lastHeight;
            displayInfo = DisplayInfoSingleton_getInstance();
            lastWidth = displayInfo.getLastWidth();
            lastHeight = displayInfo.getLastHeight();
            if (displayInfo.isPortraitWH(lastWidth, lastHeight)) {
                this.setImages(0, lastWidth, lastHeight);
            } else {
                this.setImages(2, lastWidth, lastHeight);
            }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(IllegalArgumentException))) {
            IllegalArgumentException e = (IllegalArgumentException)jcaught5;
            jtemp10 = ExceptionUtil_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("IllegalArgumentException ")), JR_ofString(jtemp10.getStackTrace(e))), this, JR_lit("loadProgressImages"));
            jtemp11 = NullAnimationFactory_getFactoryInstance();
            this.animation = jtemp11.getInstance1(0);
            }
            else if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp12 = ExceptionUtil_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(this.commonStrings.EXCEPTION_LABEL), JR_ofString(jtemp12.getStackTrace(e))), this, JR_lit("loadProgressImages"));
            jtemp13 = NullAnimationFactory_getFactoryInstance();
            this.animation = jtemp13.getInstance1(0);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual bool isInitialized()
   {
        if (this.midletActivity != AndroidUtil_NULL_ACTIVITY) {
            return true;
        } else {
            return false;
        }
   }
   virtual void start()
   {
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME);
            ProgressCanvas::start();
            this.midletActivity.runOnUiThread(this.showTitleProgressBarRunnable);
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual void end()
   {
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
            this.midletActivity.runOnUiThread(this.dismissTitleProgressBarRunnable);
            ProgressCanvas::end();
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME, e);
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual void addEarlyPortion(int value, JString text, int index)
   {
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            this.portion = value;
            ProgressCanvas::addEarlyPortion(value, text, index);
            if (this.midletActivity != AndroidUtil_NULL_ACTIVITY) {
                this.midletActivity.runOnUiThread(this.titleProgressDialogPortionSetProgressRunnable);
            }
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   virtual void addPortion(int value, JString text, int index)
   {
        {
            JR_Frame jtry9;
            Throwable jrethrow9 = null;
            JR_push(&jtry9);
            if (setjmp(jtry9.buf) == 0) {
            this.portion = value;
            ProgressCanvas::addPortion(value, text, index);
            this.midletActivity.runOnUiThread(this.titleProgressDialogPortionSetProgressRunnable);
            JR_pop(&jtry9);
            } else {
            Throwable jcaught9 = jtry9.exception;
            if (JR_isA(jcaught9, class(Exception))) {
            Exception e = (Exception)jcaught9;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
            }
            else jrethrow9 = jcaught9;
            }
            if (jrethrow9 != null) JR_throw(jrethrow9);
        }
   }
   virtual void addNormalPortion(int value, JString text)
   {
        {
            JR_Frame jtry10;
            Throwable jrethrow10 = null;
            JR_push(&jtry10);
            if (setjmp(jtry10.buf) == 0) {
            this.portion = value;
            ProgressCanvas::addNormalPortion(value, text);
            this.midletActivity.runOnUiThread(this.titleProgressDialogPortionSetProgressRunnable);
            JR_pop(&jtry10);
            } else {
            Throwable jcaught10 = jtry10.exception;
            if (JR_isA(jcaught10, class(Exception))) {
            Exception e = (Exception)jcaught10;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
            }
            else jrethrow10 = jcaught10;
            }
            if (jrethrow10 != null) JR_throw(jrethrow10);
        }
   }
   virtual void setValue(int value)
   {
        {
            JR_Frame jtry11;
            Throwable jrethrow11 = null;
            JR_push(&jtry11);
            if (setjmp(jtry11.buf) == 0) {
            ProgressCanvas::setValue(value);
            this.midletActivity.runOnUiThread(this.titleProgressDialogSetProgressRunnable);
            JR_pop(&jtry11);
            } else {
            Throwable jcaught11 = jtry11.exception;
            if (JR_isA(jcaught11, class(Exception))) {
            Exception e = (Exception)jcaught11;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setValue"), e);
            }
            else jrethrow11 = jcaught11;
            }
            if (jrethrow11 != null) JR_throw(jrethrow11);
        }
   }
   virtual void waitUntilDisplayed()
   {
   }
   void setImages(int index, int lastWidth, int lastHeight)
   {
      Features jtemp14;
      MainFeatureFactory jtemp15;
      ImageScaleUtil jtemp16;
      ImageScaleUtil jtemp17;
        Image image;
        image = this.image;
        if (image != (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
            jtemp15 = MainFeatureFactory_getInstance();
            jtemp14 = Features_getInstance();
            if (jtemp14.isFeature(jtemp15.FULL_SCREEN)) {
                if (this.IMAGE[index] == (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
                    jtemp17 = ImageScaleUtil_getInstance();
                    this.IMAGE[index] = jtemp17.createImage2(ImageCacheFactory_getInstance(), image, ((float) lastWidth), ((float) image.getWidth()), ((float) lastHeight) - 20.0f, ((float) image.getHeight()), false);
                }
            } else {
                int nextIndex;
                nextIndex = index + 1;
                if (this.IMAGE[nextIndex] == (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
                    jtemp16 = ImageScaleUtil_getInstance();
                    this.IMAGE[nextIndex] = jtemp16.createImage2(ImageCacheFactory_getInstance(), image, ((float) lastWidth), ((float) image.getWidth()), ((float) lastHeight) - 28.0f, ((float) image.getHeight()), false);
                }
            }
        }
   }
   virtual void initOpenGL(Graphics graphics)
   {
      ImageCache jtemp18;
        PreResourceImageUtil preResourceImageUtil;
        int size;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        jtemp18 = GameFeatureImageCacheFactory_getInstance();
        this.image = jtemp18.getWithKey((AndroidBasicTitleProgressBar_jclinit(), AndroidBasicTitleProgressBar_RESOURCE));
        preResourceImageUtil = PreResourceImageUtil_getInstance();
        size = JR_len(this.IMAGE);
        { int index; for (index = 0; index < size; index++) {
            if (this.IMAGE[index] != (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
                this.IMAGE[index] = preResourceImageUtil.encapsulate(this.IMAGE[index]);
            }
        } }
        this.updateCurrent();
   }
   virtual void update(Graphics graphics)
   {
      ImageCache jtemp19;
        PreResourceImageUtil preResourceImageUtil;
        int size;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.UPDATE);
        this.initOpenGL(graphics);
        jtemp19 = GameFeatureImageCacheFactory_getInstance();
        this.image = jtemp19.getWithKey((AndroidBasicTitleProgressBar_jclinit(), AndroidBasicTitleProgressBar_RESOURCE));
        preResourceImageUtil = PreResourceImageUtil_getInstance();
        size = JR_len(this.IMAGE);
        { int index; for (index = 0; index < size; index++) {
            if (this.IMAGE[index] != (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
                preResourceImageUtil.update(graphics, this.IMAGE[index]);
            }
        } }
   }
   Image getImage(int index)
   {
      Features jtemp20;
      MainFeatureFactory jtemp21;
        Image image;
        image = (NullImage_jclinit(), NullImage_NULL_IMAGE);
        jtemp21 = MainFeatureFactory_getInstance();
        jtemp20 = Features_getInstance();
        if (jtemp20.isFeature(jtemp21.FULL_SCREEN)) {
            image = this.IMAGE[index];
        } else {
            image = this.IMAGE[index + 1];
        }
        return image;
   }
   virtual void paint2(Graphics graphics)
   {
        {
            JR_Frame jtry12;
            Throwable jrethrow12 = null;
            JR_push(&jtry12);
            if (setjmp(jtry12.buf) == 0) {
            this.animation.paintXY(graphics, 0, 20);
            ProgressCanvas::paint2(graphics);
            JR_pop(&jtry12);
            } else {
            Throwable jcaught12 = jtry12.exception;
            if (JR_isA(jcaught12, class(Exception))) {
            Exception e = (Exception)jcaught12;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT, e);
            }
            else jrethrow12 = jcaught12;
            }
            if (jrethrow12 != null) JR_throw(jrethrow12);
        }
   }
   virtual void setBackground(bool background)
   {
        ProgressCanvas::setBackground(background);
        this.updateCurrent();
   }
   virtual void setPortion(int portion)
   {
        this.portion = portion;
   }
   virtual int getPortion()
   {
        return this.portion;
   }
};

JString AndroidBasicTitleProgressBar_RESOURCE;
int AndroidBasicTitleProgressBar_background = 0;

void AndroidBasicTitleProgressBar_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AndroidBasicTitleProgressBar_RESOURCE = JR_lit("ProgressImage");
}

void AndroidBasicTitleProgressBar_setBackgroundResource(int background)
{
        AndroidBasicTitleProgressBar_background = background;
}


