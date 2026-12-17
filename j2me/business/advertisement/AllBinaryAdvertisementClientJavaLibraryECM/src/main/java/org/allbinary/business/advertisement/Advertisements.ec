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
// package org.allbinary.business.advertisement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "AdvertisementProcessorInterface"
import "MyRandomFactory"
import "LockedUtil"

public class Advertisements : JObject
{
public:
   BasicArrayList bannerList;
   BasicArrayList pageList;
   MyRandomFactory myRandomFactory;

   void jfields_Advertisements()
   {
    this.bannerList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.pageList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.myRandomFactory = MyRandomFactory_getInstance();
   }

   Advertisements jinit_Advertisements_0()
   {
      jinit_JObject_0();
      jfields_Advertisements();
      return this;
   }
   virtual void addPage(AdvertisementProcessorInterface advertisementProcessorInterface)
   {
        if (!this.pageList.contains(advertisementProcessorInterface)) {
            this.pageList.add(advertisementProcessorInterface);
        }
   }
   virtual void startRandomPage()
   {
        int size;
        size = this.pageList.size();
        if (size > 0) {
            int random;
            AdvertisementProcessorInterface advertisementProcessorInterface;
            random = this.myRandomFactory.getAbsoluteNextInt(size);
            advertisementProcessorInterface = ((AdvertisementProcessorInterface)(this.pageList.objectArray[JR_index((void *)(this.pageList.objectArray), random)]));
            advertisementProcessorInterface.start();
        }
   }
   virtual void processRandomPage()
   {
      LockedUtil jtemp1;
        jtemp1 = LockedUtil_getInstance();
        if (jtemp1.isLocked()) {
            int size;
            size = this.pageList.size();
            if (size > 0) {
                int random;
                AdvertisementProcessorInterface advertisementProcessorInterface;
                random = this.myRandomFactory.getAbsoluteNextInt(size);
                advertisementProcessorInterface = ((AdvertisementProcessorInterface)(this.pageList.objectArray[JR_index((void *)(this.pageList.objectArray), random)]));
                advertisementProcessorInterface.process();
            }
        }
   }
   virtual void stopAllPage()
   {
        
        { int index; for (index = this.pageList.size(); --index >= 0; ) {
            AdvertisementProcessorInterface advertisementProcessorInterface;
            advertisementProcessorInterface = ((AdvertisementProcessorInterface)(this.pageList.objectArray[JR_index((void *)(this.pageList.objectArray), index)]));
            advertisementProcessorInterface.stop();
        } }
   }
   virtual void addBanner(AdvertisementProcessorInterface advertisementProcessorInterface)
   {
        if (!this.bannerList.contains(advertisementProcessorInterface)) {
            this.bannerList.add(advertisementProcessorInterface);
        }
   }
   virtual void startAll()
   {
        
        { int index; for (index = this.bannerList.size(); --index >= 0; ) {
            AdvertisementProcessorInterface advertisementProcessorInterface;
            advertisementProcessorInterface = ((AdvertisementProcessorInterface)(this.bannerList.objectArray[JR_index((void *)(this.bannerList.objectArray), index)]));
            advertisementProcessorInterface.start();
        } }
   }
   virtual void stopAllBanner()
   {
        
        { int index; for (index = this.bannerList.size(); --index >= 0; ) {
            AdvertisementProcessorInterface advertisementProcessorInterface;
            advertisementProcessorInterface = ((AdvertisementProcessorInterface)(this.bannerList.objectArray[JR_index((void *)(this.bannerList.objectArray), index)]));
            advertisementProcessorInterface.stop();
        } }
   }
   virtual AdvertisementProcessorInterface getBanner(int index)
   {
        AdvertisementProcessorInterface advertisementProcessorInterface;
        advertisementProcessorInterface = ((AdvertisementProcessorInterface)(this.bannerList.objectArray[JR_index((void *)(this.bannerList.objectArray), index)]));
        return advertisementProcessorInterface;
   }
   virtual void stopAll()
   {
        this.stopAllBanner();
        this.stopAllPage();
   }
};


void Advertisements_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


