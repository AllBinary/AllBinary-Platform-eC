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
import "ImageCacheBase"
import "TsUtil"
import "ConcurrentImageLoadingProcessor"
import "BaseImageLoadingProcessor"
import "CommonStrings"
import "CommonSeps"
import "ResourceUtil"
import "GameGlobalsFactory"
import "GDResources"
import "BasicArrayListD"
import "BasicArrayList"
import "SynchObject"
import "Processor"
import "ProgressCanvasFactory"
import "ProgressCanvas"
import "LogUtil"
import "J2MEUtil"
import "ABToGBUtil"
import "AllBinaryGameCanvas"
import "LazyImageRotationAnimation"
import "Image"
import "InputStream"
import "ImageFactory"
import "NullImage"
import "StringMaker"
import "StringUtil"
import "Memory"
import "GDLazyResources"

public class ImageCache : ImageCacheBase
{
public:
   TsUtil tsUtil;
   BaseImageLoadingProcessor concurrentImageLoadingProcessor;
   CommonStrings commonStrings;
   CommonSeps commonSeps;
   ResourceUtil resourceUtil;
   GameGlobalsFactory gameGlobalsFactory;
   GDResources gdResources;
   BasicArrayList loadNowList;
   BasicArrayList loadSoonList;
   BasicArrayList loadList;
   BasicArrayList loadAfterList;
   SynchObject lock;
   bool firstTime;
   int totalLoaded;
   bool progressEnded;
   bool hasAnyLazyAnimationFactories;
   Processor processor;
   Processor endProcessor;
   JString LOAD_IMAGE_FOR_ANIMATION;

   void jfields_ImageCache()
   {
    this.tsUtil = TsUtil_getInstance();
    this.concurrentImageLoadingProcessor = (ConcurrentImageLoadingProcessor { }).jinit_ConcurrentImageLoadingProcessor_1(this);
    this.commonStrings = CommonStrings_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.resourceUtil = ResourceUtil_getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory_getInstance();
    this.gdResources = GDResources_getInstance();
    this.loadNowList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.loadSoonList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.loadList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.loadAfterList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.lock = (SynchObject { }).jinit_SynchObject_0();
    this.firstTime = true;
    this.totalLoaded = 0;
    this.progressEnded = false;
    this.hasAnyLazyAnimationFactories = false;
    this.processor = (ImageCache_FirstProcessor { }).jinit_ImageCache_FirstProcessor_0();
    this.endProcessor = Processor_getInstance();
    this.LOAD_IMAGE_FOR_ANIMATION = JR_lit("Load Image Animation");
   }
   ImageCache jinit_ImageCache_0()
   {
      jinit_ImageCacheBase_0();
      jfields_ImageCache();
      {
      }
      return this;
   }
   virtual void firstProcess()
   {
        LogUtil logUtil;
        bool isHTML;
        logUtil = LogUtil_getInstance();
        isHTML = J2MEUtil_isHTML();
        if (isHTML) {
            this.processor = Processor_getInstance();
            this.endProcessor = (ImageCache_HTMLEndProcessor { }).jinit_ImageCache_HTMLEndProcessor_0();
        } else {
            this.processor = (ImageCache_NotHTMLProcessor { }).jinit_ImageCache_NotHTMLProcessor_0();
            this.endProcessor = (ImageCache_NotHTMLEndProcessor { }).jinit_ImageCache_NotHTMLEndProcessor_0();
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                this.runTask();
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                logUtil.putF(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
        }
   }
   virtual void addListener(JObject renderer)
   {
   }
   virtual void waitForLoadNow()
   {
        if (this.firstTime) {
            ABToGBUtil abToGBUtil;
            AllBinaryGameCanvas abCanvas;
            abToGBUtil = ABToGBUtil_getInstance();
            abCanvas = ((AllBinaryGameCanvas)(abToGBUtil.abCanvas));
            while (this.loadNowList.isEmpty() && (!abCanvas.isInitialized() || (abCanvas.isInitialized() && this.hasAnyLazyAnimationFactories)) && !this.progressEnded) {
                Thread_sleep_1(120);
            }
            this.firstTime = false;
        }
   }
   virtual void loadImageForAnimation()
   {
        LazyImageRotationAnimation lazyImageRotationAnimation;
        lazyImageRotationAnimation = null;
        JR_monitorEnter(this.lock);
        {
            if (this.loadNowList.isEmpty()) {
                this.endProcessor.process();
                if (this.loadSoonList.isEmpty()) {
                    if (this.loadAfterList.isEmpty()) {
                        if (this.firstTime) {
                        } else if (this.gameGlobalsFactory.newCanvas) {
                        } else {
                            this.loadNextImage();
                        }
                        return;
                    } else {
                        lazyImageRotationAnimation = ((LazyImageRotationAnimation)(this.loadAfterList.get_(0)));
                        if (this.loadImageForLazyAnimation(lazyImageRotationAnimation)) {
                            this.loadAfterList.remove(lazyImageRotationAnimation);
                        }
                    }
                } else {
                    lazyImageRotationAnimation = ((LazyImageRotationAnimation)(this.loadSoonList.get_(0)));
                    if (this.loadImageForLazyAnimation(lazyImageRotationAnimation)) {
                        this.loadSoonList.remove(lazyImageRotationAnimation);
                    }
                }
                return;
            }
            lazyImageRotationAnimation = ((LazyImageRotationAnimation)(this.loadNowList.get_(0)));
        }
        JR_monitorExit(this.lock);
        if (this.loadImageForLazyAnimation(lazyImageRotationAnimation)) {
            ProgressCanvas progressCanvas;
            bool isHTML;
            JR_monitorEnter(this.lock);
            {
                this.loadNowList.remove(lazyImageRotationAnimation);
            }
            JR_monitorExit(this.lock);
            if (lazyImageRotationAnimation.layoutIndex != 0) {
                BasicArrayList list;
                list = this.getAssociated(lazyImageRotationAnimation);
                JR_monitorEnter(this.lock);
                {
                    int size;
                    size = list.size();
                    if (size > 0) {
                        this.loadSoonList.addAllList(list);
                    }
                }
                JR_monitorExit(this.lock);
            }
            progressCanvas = ProgressCanvasFactory_getInstance();
            isHTML = J2MEUtil_isHTML();
            if (this.loadNowList.isEmpty() && (!isHTML || this.firstTime)) {
                progressCanvas.endFromInitialLazyLoadingComplete();
            } else {
                if (this.totalLoaded % 10 == 0) {
                    progressCanvas.addNormalPortion(1, this.LOAD_IMAGE_FOR_ANIMATION);
                }
            }
        }
   }
   virtual void loadImages()
   {
        while (!this.loadList.isEmpty() || !this.loadNowList.isEmpty()) {
            this.loadImageForAnimations();
            this.loadNextImage();
        }
   }
   virtual void loadImageForAnimations()
   {
        while (!this.loadNowList.isEmpty()) {
            this.loadImageForAnimation();
        }
   }
   virtual void loadRemainingAnimations()
   {
        while (!this.loadAfterList.isEmpty() || !this.loadNowList.isEmpty()) {
            LazyImageRotationAnimation lazyImageRotationAnimation;
            while (!this.loadNowList.isEmpty()) {
                this.loadImageForAnimation();
            }
            lazyImageRotationAnimation = null;
            JR_monitorEnter(this.lock);
            {
                if (!this.loadAfterList.isEmpty()) {
                    lazyImageRotationAnimation = ((LazyImageRotationAnimation)(this.loadAfterList.removeAt(0)));
                }
            }
            JR_monitorExit(this.lock);
            if (lazyImageRotationAnimation != null) {
                this.loadImageForLazyAnimation(lazyImageRotationAnimation);
            }
        }
   }
   bool loadImageForLazyAnimation(LazyImageRotationAnimation lazyImageRotationAnimation)
   {
        Image image;
        image = lazyImageRotationAnimation.animationInterfaceFactoryInterface.getImage();
        if (this.loadImage(image)) {
            lazyImageRotationAnimation.setRealAnimation();
            return true;
        }
        return false;
   }
   void loadNextImage()
   {
        Image image;
        image = null;
        JR_monitorEnter(this.lock);
        {
            if (this.loadList.size() == 0) {
                return;
            }
            image = ((Image)(this.loadList.removeAt(0)));
        }
        JR_monitorExit(this.lock);
        this.loadImage(image);
   }
   bool loadImage(Image image)
   {
        if (image.isReady()) {
            return true;
        } else {
            if (image.getImage() != null) {
                if (image.setReady()) {
                    if (image.isReady()) {
                        this.totalLoaded++;
                        return true;
                    }
                }
            } else {
                JString key;
                Image image2;
                key = image.getName();
                image2 = this.creatImage(key);
                if (image2.isReady()) {
                    this.init(image, image2);
                    return true;
                } else {
                    image.setImage(image2.getImage());
                }
            }
        }
        return false;
   }
   virtual void init(Image image, Image image2)
   {
        image.init_1_Object(image2.getImage());
   }
   virtual Image creatImage(JString key)
   {
      ImageFactory jtemp1;
        InputStream inputStream;
        Image image;
        inputStream = this.resourceUtil.getResourceAsStream(key);
        jtemp1 = ImageFactory_getInstance();
        image = jtemp1.createImageFromInputStream_1(inputStream);
        image.setName(key);
        return image;
   }
   virtual Image get_(JString caller, int width, int height)
   {
        int foundIndex;
        Image image;
        foundIndex = this.getIndexWH(width, height);
        image = this.getFromAvailable(foundIndex, width, height);
        if (image == (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
            this.volume += width * height;
            if (this.volume > 32000) {
                this.tsUtil.gc();
                this.volume = 0;
            }
            image = this.createImage(caller, width, height);
            if (this.nextIndex > JR_len(this.widths) - 1) {
                if (foundIndex == -1) {
                    foundIndex = this.nextIndex;
                    this.widths[this.nextIndex] = width;
                    this.heights[this.nextIndex] = height;
                    this.nextIndex++;
                }
                this.listOfList[foundIndex].add(image);
            }
        }
        return image;
   }
   virtual Image getWithKey(JObject key)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringUtil jtemp5;
        Image image;
        image = this.getImage(key);
        if (image == (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
            InputStream inputStream;
            inputStream = null;
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                image = this.createImageFromInputStream(key, inputStream);
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e = (Exception)jcaught2;
                this.logUtil.put(JR_lit("Exception: Trying Again After GC"), this, this.commonStrings.GET, e);
                jtemp5 = StringUtil_getInstance();
                jtemp4 = (StringMaker { }).jinit_StringMaker_0();
                jtemp3 = jtemp4.append(JR_lit("InputStream: "));
                jtemp2 = jtemp3.append(jtemp5.toString1(inputStream));
                this.logUtil.putF(jtemp2.toString(), this, this.commonStrings.GET);
                this.tsUtil.gc();
                this.tsUtil.gc();
                this.logUtil.putF(Memory_getInfo(), this, this.commonStrings.GET);
                Thread_sleep_1(100);
                image = this.createImageFromInputStream(key, inputStream);
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
            this.hashtable.put_2_ObjectObject(key, image);
        }
        return image;
   }
   virtual int getIndex(JObject key)
   {
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringUtil jtemp9;
        GDResources gdResources;
        JString * resourceStringArray;
        int size;
        gdResources = GDResources_getInstance();
        resourceStringArray = gdResources.resourceStringArray;
        size = JR_len(resourceStringArray);
        { int index; for (index = 0; index < size; index++) {
            if (resourceStringArray[index] == key) {
                return index;
            }
        } }
        jtemp9 = StringUtil_getInstance();
        jtemp8 = (StringMaker { }).jinit_StringMaker_0();
        jtemp7 = jtemp8.append(JR_lit("unable to find key: "));
        jtemp6 = jtemp7.append(jtemp9.toString1(key));
        this.logUtil.putF(jtemp6.toString(), this, this.commonStrings.RUN);
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual Image createImageFromInputStream(JObject key, InputStream inputStream)
   {
        GDLazyResources gdLazyResources;
        JString * resourceStringArray;
        int size;
        int index;
        int width;
        int height;
        Image image;
        gdLazyResources = GDLazyResources_getInstance();
        resourceStringArray = gdLazyResources.requiredResourcesBeforeLoadingArray;
        size = JR_len(resourceStringArray);
        { int index; for (index = 0; index < size; index++) {
            if (key == resourceStringArray[index]) {
                return this.creatImage(((JString)(key)));
            }
        } }
        this.runTask();
        index = this.getIndex(key);
        width = gdLazyResources.imageResourceWidthArray[index];
        height = gdLazyResources.imageResourceHeightArray[index];
        image = this.createImageLater(((JString)(key)), width, height);
        JR_monitorEnter(this.lock);
        {
            this.loadList.add(image);
        }
        JR_monitorExit(this.lock);
        return image;
   }
   virtual Image createImageLater(JString key, int width, int height)
   {
        return Image_createImageLater(key, width, height);
   }
   virtual BasicArrayList getAssociated(LazyImageRotationAnimation lazyImageRotationAnimation)
   {
        BasicArrayList list;
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        JR_monitorEnter(this.lock);
        {
            LazyImageRotationAnimation lazyImageRotationAnimation2;
            int size;
            int size2;
            lazyImageRotationAnimation2 = null;
            size = this.loadAfterList.size();
            { int index; for (index = 0; index < size; index++) {
                lazyImageRotationAnimation2 = ((LazyImageRotationAnimation)(this.loadAfterList.get_(index)));
                if (lazyImageRotationAnimation2.instanceId == lazyImageRotationAnimation.instanceId) {
                    list.add(lazyImageRotationAnimation2);
                }
            } }
            size2 = list.size();
            { int index; for (index = 0; index < size2; index++) {
                this.loadAfterList.remove(list.get_(index));
            } }
        }
        JR_monitorExit(this.lock);
        return list;
   }
   virtual void add(LazyImageRotationAnimation lazyImageRotationAnimation)
   {
        JR_monitorEnter(this.lock);
        {
            this.loadAfterList.add(lazyImageRotationAnimation);
        }
        JR_monitorExit(this.lock);
   }
   virtual void insertFirst(LazyImageRotationAnimation lazyImageRotationAnimation)
   {
        if (this.loadNowList.contains(lazyImageRotationAnimation)) {
        } else {
            JR_monitorEnter(this.lock);
            {
                this.loadNowList.add(lazyImageRotationAnimation);
                this.loadAfterList.remove(lazyImageRotationAnimation);
            }
            JR_monitorExit(this.lock);
        }
        this.runTask();
   }
   virtual void progressEnded()
   {
        this.progressEnded = true;
   }
   virtual void runTask()
   {
        this.processor.process();
   }
   virtual void initProgress()
   {
        if (this.firstTime) {
            this.firstTime = false;
        }
   }
   virtual bool isLazy()
   {
        return true;
   }
};

ImageCache ImageCache_NULL_IMAGE_CACHE;

void ImageCache_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageCache_NULL_IMAGE_CACHE = (ImageCache { }).jinit_ImageCache_0();
}

public class ImageCache_NotHTMLProcessor : Processor
{
public:

   ImageCache_NotHTMLProcessor jinit_ImageCache_NotHTMLProcessor_0()
   {
      jinit_Processor_0();
      return this;
   }
   virtual void process()
   {
            this.concurrentImageLoadingProcessor.runTask();
   }
};


void ImageCache_NotHTMLProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class ImageCache_NotHTMLEndProcessor : Processor
{
public:

   ImageCache_NotHTMLEndProcessor jinit_ImageCache_NotHTMLEndProcessor_0()
   {
      jinit_Processor_0();
      return this;
   }
   virtual void process()
   {
            ProgressCanvas progressCanvas;
            progressCanvas = ProgressCanvasFactory_getInstance();
            progressCanvas.endIfPaintedSinceStart();
   }
};


void ImageCache_NotHTMLEndProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class ImageCache_HTMLEndProcessor : Processor
{
public:

   ImageCache_HTMLEndProcessor jinit_ImageCache_HTMLEndProcessor_0()
   {
      jinit_Processor_0();
      return this;
   }
   virtual void process()
   {
            int size;
            size = this.gdResources.currentLayoutRequiredTotal;
            if (size == 0) {
                ProgressCanvas progressCanvas;
                progressCanvas = ProgressCanvasFactory_getInstance();
                progressCanvas.endIfPaintedSinceStart();
            } else if (this.totalLoaded > size / 12) {
                ProgressCanvas progressCanvas;
                progressCanvas = ProgressCanvasFactory_getInstance();
                progressCanvas.endIfPaintedSinceStart();
                this.endProcessor = (ImageCache_NotHTMLEndProcessor { }).jinit_ImageCache_NotHTMLEndProcessor_0();
            }
   }
};


void ImageCache_HTMLEndProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class ImageCache_FirstProcessor : Processor
{
public:

   ImageCache_FirstProcessor jinit_ImageCache_FirstProcessor_0()
   {
      jinit_Processor_0();
      return this;
   }
   virtual void process()
   {
            this.firstProcess();
   }
};


void ImageCache_FirstProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


