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
import "TsUtil"
import "GDResources"
import "StringMaker"
import "StringUtil"
import "Image"
import "NullImage"
import "ResourceUtil"
import "InputStream"
import "Memory"
import "J2MEUtil"

public class ImageCache : ImageCacheBase
{
public:
   CommonStrings commonStrings;
   TsUtil tsUtil;

   void jfields_ImageCache()
   {
    this.commonStrings = CommonStrings_getInstance();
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
            if (resourceStringArray[JR_index((void *)(resourceStringArray), index)] == key) {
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
      BasicArrayList jtemp5;
        int foundIndex;
        Image image;
        foundIndex = this.getIndexWH(width, height);
        image = this.getFromAvailable(foundIndex, width, height);
        if (image == (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
            int * widths;
            this.volume += width * height;
            if (this.volume > 32000) {
                this.tsUtil.gc();
                this.volume = 0;
            }
            image = this.createImage(caller, width, height);
            widths = this.widths;
            if (this.nextIndex > JR_len(widths) - 1) {
                if (foundIndex == -1) {
                    foundIndex = this.nextIndex;
                    widths[JR_index((void *)(widths), this.nextIndex)] = width;
                    this.heights[JR_index((void *)(this.heights), this.nextIndex)] = height;
                    this.nextIndex++;
                }
                jtemp5 = this.listOfList[JR_index((void *)(this.listOfList), foundIndex)];
                jtemp5.add(image);
            }
        }
        return image;
   }
   virtual Image getWithKey(JObject key)
   {
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringUtil jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringUtil jtemp13;
        Image image;
        image = this.getImage(key);
        if (image == (NullImage_jclinit(), NullImage_NULL_IMAGE)) {
            ResourceUtil resourceUtil;
            InputStream resourceInputStream;
            resourceUtil = ResourceUtil_getInstance();
            resourceInputStream = resourceUtil.getResourceAsStream(((JString)(key)));
            if (resourceInputStream == null) {
                jtemp9 = StringUtil_getInstance();
                jtemp8 = (StringMaker { }).jinit_StringMaker_0();
                jtemp7 = jtemp8.append(JR_lit("Image resource is not available for key: "));
                jtemp6 = jtemp7.append(jtemp9.toString1(key));
                JR_throw((RuntimeException { }).jinit_RuntimeException_1(jtemp6.toString()));
            }
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                image = this.createImageFromInputStream(key, resourceInputStream);
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                this.logUtil.put(JR_lit("Exception: Trying Again After GC"), this, this.commonStrings.GET, e);
                jtemp13 = StringUtil_getInstance();
                jtemp12 = (StringMaker { }).jinit_StringMaker_0();
                jtemp11 = jtemp12.append(JR_lit("InputStream: "));
                jtemp10 = jtemp11.append(jtemp13.toString1(resourceInputStream));
                this.logUtil.putF(jtemp10.toString(), this, this.commonStrings.GET);
                this.tsUtil.gc();
                this.tsUtil.gc();
                this.logUtil.putF(Memory_getInfo(), this, this.commonStrings.GET);
                Thread_sleep(100);
                image = this.createImageFromInputStream(key, resourceInputStream);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
            if (J2MEUtil_isHTML()) {
            } else {
                resourceInputStream.close();
            }
            this.hashtable.put(key, image);
        }
        return image;
   }
   virtual void loadImageForAnimation()
   {
   }
   virtual void progressEnded()
   {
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


