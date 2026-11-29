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
import "CommonStrings"
import "ABSystemWrapper"
import "TsUtil"
import "GDResources"
import "StringMaker"
import "StringUtil"
import "Image"
import "NullImage"
import "ResourceUtil"
import "InputStream"
import "Memory"

public class ImageCache : ImageCacheBase
{
public:
   CommonStrings commonStrings;
   ABSystemWrapper systemWrapper;
   TsUtil tsUtil;

   void jfields_ImageCache()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.systemWrapper = ABSystemWrapper_getInstance();
    this.tsUtil = TsUtil_getInstance();
   }
   ImageCache jinit_ImageCache_0()
   {
      jinit_ImageCacheBase_0();
      jfields_ImageCache();
      {
      }
      return this;
   }
   virtual void addListener(JObject renderer)
   {
   }
   virtual int getIndex(JObject key)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringUtil jtemp4;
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
        jtemp4 = StringUtil_getInstance();
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(JR_lit("unable to find key: "));
        jtemp1 = jtemp2.append(jtemp4.toString1(key));
        this.logUtil.putF(jtemp1.toString(), this, this.commonStrings.RUN);
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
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
            if (foundIndex == -1) {
                foundIndex = this.nextIndex;
                this.widths[this.nextIndex] = width;
                this.heights[this.nextIndex] = height;
                this.nextIndex++;
            }
            this.listOfList[foundIndex].add(image);
        }
        return image;
   }
   virtual Image getWithKey(JObject key)
   {
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringUtil jtemp8;
        ResourceUtil resourceUtil;
        Integer resourceId;
        Image image;
        resourceUtil = ResourceUtil_getInstance();
        resourceId = resourceUtil.getResourceId(((JString)(key)));
        image = this.getImage(resourceId);
        if (image == (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
            InputStream inputStream;
            inputStream = resourceUtil.getResourceAsStream(((JString)(key)));
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                this.logUtil.putF(Memory_getInfo(), this, this.commonStrings.GET);
                image = this.createImageFromInputStream(key, inputStream);
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                this.logUtil.put(JR_lit("Exception: Trying Again After GC"), this, this.commonStrings.GET, e);
                jtemp8 = StringUtil_getInstance();
                jtemp7 = (StringMaker { }).jinit_StringMaker_0();
                jtemp6 = jtemp7.append(JR_lit("InputStream: "));
                jtemp5 = jtemp6.append(jtemp8.toString1(inputStream));
                this.logUtil.putF(jtemp5.toString(), this, this.commonStrings.GET);
                this.tsUtil.gc();
                this.tsUtil.gc();
                this.logUtil.putF(Memory_getInfo(), this, this.commonStrings.GET);
                Thread_sleep_1(100);
                image = this.createImageFromInputStream(key, inputStream);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
            inputStream.close();
            this.hashtable.put_2_ObjectObject(resourceId, image);
        }
        return image;
   }
   virtual void runTask()
   {
   }
   virtual bool isLazy()
   {
        return false;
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


