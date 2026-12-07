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
// package org.allbinary.media.image.comparison.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageIOInterface"
import "LogUtil"
import "CommonStrings"
import "AllMotionRectanglesResultsCacheSingleton"
import "AutomaticCacheInterface"
import "MotionRectanglesResultsFrameCacheable"
import "MotionRectangles"
import "ConsolidatedMotionRectanglesResultsCacheSingleton"
import "ConstrainedMotionRectanglesResultsCacheSingleton"
import "StringMaker"
import "ImageOutputData"
import "LongUtil"
import "MediaDataFactory"
import "BufferedImageCacheable"
import "ImageComparisonResult"
import "BufferedImage"
import "BufferedImageInfoFactory"
import "BufferedImageInfo"
import "BufferedImagePoolSingleton"
import "PoolInterface"
import "Graphics"
import "BasicArrayList"
import "MotionRectangle"
import "Rectangle"
import "Color"
import "ImagePersistanceUtil"

public class MotionRectanglesImageInputOutput : JObject
{
public:
   LogUtil logUtil;
   int NUMBER_OF_IMAGES;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageIOInterface") || JObject::jimplements(jname);
   }

   void jfields_MotionRectanglesImageInputOutput()
   {
    this.logUtil = LogUtil_getInstance();
    this.NUMBER_OF_IMAGES = 1;
   }
   MotionRectanglesImageInputOutput jinit_MotionRectanglesImageInputOutput_0()
   {
      jinit_JObject_0();
      jfields_MotionRectanglesImageInputOutput();
      {
      }
      return this;
   }
   virtual void save(Long frame)
   {
        CommonStrings commonStrings;
        MotionRectanglesResultsFrameCacheable motionRectanglesResultsFrameCacheable;
        commonStrings = CommonStrings_getInstance();
        motionRectanglesResultsFrameCacheable = ((MotionRectanglesResultsFrameCacheable)(((JObject)((void * (*)(void *, void *))JR_method((((JObject)(AllMotionRectanglesResultsCacheSingleton_getInstance()))), "get_"))((((JObject)(AllMotionRectanglesResultsCacheSingleton_getInstance()))), frame))));
        if (motionRectanglesResultsFrameCacheable != null) {
            MotionRectangles motionRectangles;
            motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles();
            this.save_2(motionRectangles, frame);
            motionRectanglesResultsFrameCacheable = ((MotionRectanglesResultsFrameCacheable)(((JObject)((void * (*)(void *, void *))JR_method((((JObject)(ConsolidatedMotionRectanglesResultsCacheSingleton_getInstance()))), "get_"))((((JObject)(ConsolidatedMotionRectanglesResultsCacheSingleton_getInstance()))), frame))));
            motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles();
            this.save_2(motionRectangles, frame);
            motionRectanglesResultsFrameCacheable = ((MotionRectanglesResultsFrameCacheable)(((JObject)((void * (*)(void *, void *))JR_method((((JObject)(ConstrainedMotionRectanglesResultsCacheSingleton_getInstance()))), "get_"))((((JObject)(ConstrainedMotionRectanglesResultsCacheSingleton_getInstance()))), frame))));
            motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles();
            this.save_2(motionRectangles, frame);
        } else {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("No Motion Rectangle Results for Frame: ")), JR_ofObject(frame)), this, commonStrings.SAVE);
        }
   }
   virtual void save_2(MotionRectangles motionRectangles, Long frame)
   {
      MediaDataFactory jtemp1;
      MediaDataFactory jtemp2;
      MediaDataFactory jtemp3;
      BufferedImage jtemp4;
      BufferedImage jtemp5;
      BufferedImage jtemp6;
        CommonStrings commonStrings;
        StringMaker filePathStringBuffer;
        StringMaker filePathStringBuffer1;
        StringMaker filePathStringBuffer2;
        StringMaker filePathStringBuffer3;
        BufferedImageCacheable * bufferedImageCacheables;
        ImageComparisonResult imageComparisonInfo;
        BufferedImage originalBufferedImage;
        BufferedImageInfo bufferedImageInfo;
        JObject poolInterface;
        Graphics * bufferedImageGraphicsArray;
        BasicArrayList rectangelList;
        int size;
        ImagePersistanceUtil imagePersistanceUtil;
        commonStrings = CommonStrings_getInstance();
        filePathStringBuffer = (StringMaker { }).jinit_StringMaker_0();
        filePathStringBuffer.append((ImageOutputData_jclinit(), ImageOutputData_SAVE_PATH));
        filePathStringBuffer.append(LongUtil_fillIn(frame.toString()));
        filePathStringBuffer.append(JR_lit("_"));
        filePathStringBuffer.append(motionRectangles.getName());
        filePathStringBuffer1 = (StringMaker { }).jinit_StringMaker_0();
        filePathStringBuffer1.append(filePathStringBuffer.toString());
        filePathStringBuffer1.append(JR_lit("_1"));
        jtemp1 = MediaDataFactory_getInstance();
        filePathStringBuffer1.append(jtemp1.JPG.getExtension());
        filePathStringBuffer2 = (StringMaker { }).jinit_StringMaker_0();
        filePathStringBuffer2.append(filePathStringBuffer.toString());
        filePathStringBuffer2.append(JR_lit("_2"));
        jtemp2 = MediaDataFactory_getInstance();
        filePathStringBuffer2.append(jtemp2.JPG.getExtension());
        filePathStringBuffer3 = (StringMaker { }).jinit_StringMaker_0();
        filePathStringBuffer3.append(filePathStringBuffer.toString());
        jtemp3 = MediaDataFactory_getInstance();
        filePathStringBuffer3.append(jtemp3.JPG.getExtension());
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Motion Image File Path 1: ")), JR_ofString(filePathStringBuffer1.toString())), this, commonStrings.SAVE);
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Motion Image File Path 2: ")), JR_ofString(filePathStringBuffer2.toString())), this, commonStrings.SAVE);
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Motion Image File Path 2: ")), JR_ofString(filePathStringBuffer3.toString())), this, commonStrings.SAVE);
        bufferedImageCacheables = ((BufferedImageCacheable *) JR_newArray(sizeof(BufferedImageCacheable), this.NUMBER_OF_IMAGES));
        imageComparisonInfo = motionRectangles.getImageComparisonResult();
        originalBufferedImage = imageComparisonInfo.getBufferedImages()[0];
        bufferedImageInfo = BufferedImageInfoFactory_getInstance3(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage.getType());
        poolInterface = BufferedImagePoolSingleton_getInstance();
        { int index; for (index = 0; index < this.NUMBER_OF_IMAGES; index++) {
            bufferedImageCacheables[index] = ((BufferedImageCacheable)(((JObject)((void * (*)(void *, void *))JR_method(poolInterface, "remove"))(poolInterface, bufferedImageInfo))));
        } }
        jtemp4 = bufferedImageCacheables[0].getBufferedImage();
        jtemp4.setData(imageComparisonInfo.getBufferedImages()[1].getData());
        if (this.NUMBER_OF_IMAGES > 1) {
            jtemp5 = bufferedImageCacheables[1].getBufferedImage();
            jtemp5.setData(imageComparisonInfo.getBufferedImages()[1].getData());
        }
        bufferedImageGraphicsArray = null;
        bufferedImageGraphicsArray = ((Graphics *) JR_newArray(sizeof(Graphics), this.NUMBER_OF_IMAGES));
        { int index; for (index = 0; index < this.NUMBER_OF_IMAGES; index++) {
            jtemp6 = bufferedImageCacheables[index].getBufferedImage();
            bufferedImageGraphicsArray[index] = jtemp6.getGraphics();
        } }
        rectangelList = motionRectangles.getVector();
        size = rectangelList.size();
        { int index2; for (index2 = 0; index2 < size; index2++) {
            MotionRectangle motionRectangle;
            Rectangle rectangle;
            motionRectangle = ((MotionRectangle)(rectangelList.get_(index2)));
            rectangle = motionRectangle.getRectangle();
            { int index; for (index = 0; index < this.NUMBER_OF_IMAGES; index++) {
                bufferedImageGraphicsArray[index].setColor(Color_ORANGE);
                bufferedImageGraphicsArray[index].drawRect(rectangle.x, rectangle.y, rectangle.width, rectangle.height);
            } }
        } }
        imagePersistanceUtil = ImagePersistanceUtil_getInstance();
        if (this.NUMBER_OF_IMAGES > 1) {
            imagePersistanceUtil.saveWithImageIO_2_StringBufferedImage(filePathStringBuffer1.toString(), bufferedImageCacheables[1].getBufferedImage());
        }
        imagePersistanceUtil.saveWithImageIO_2_StringBufferedImage(filePathStringBuffer2.toString(), bufferedImageCacheables[0].getBufferedImage());
        if (this.NUMBER_OF_IMAGES > 2) {
            imagePersistanceUtil.saveWithImageIO_2_StringBufferedImage(filePathStringBuffer3.toString(), bufferedImageCacheables[2].getBufferedImage());
        }
   }
};


void MotionRectanglesImageInputOutput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


