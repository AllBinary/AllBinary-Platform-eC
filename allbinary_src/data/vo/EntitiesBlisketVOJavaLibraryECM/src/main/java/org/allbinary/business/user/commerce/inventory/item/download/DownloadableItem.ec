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
// package org.allbinary.business.user.commerce.inventory.item.download
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "ProductIdGenerator"
import "EntryData"
import "DownloadItemData"
import "BasicItemData"
import "StringValidationUtil"
import "TimeUtil"
import "HashMap"
import "Calendar"
import "BasicArrayListD"
import "BasicArrayList"
import "StdUtil"

public class DownloadableItem : JObject
{
public:
   JString id;
   JString basicItemId;
   JString enabled;
   JString system;
   JString platform;
   JString specialName;
   JString version;
   JString changes;
   JString licenseFile;
   JString file;
   Long size;
   Long validTime;
   JString retries;
   DownloadableItem jinit_DownloadableItem_1_String(JString id)
   {
      StringUtil jtemp1;
      ProductIdGenerator jtemp2;
      EntryData jtemp3;
      jinit_JObject_0();
      {
        JString EMPTY_STRING;
        jtemp1 = StringUtil_getInstance();
        EMPTY_STRING = jtemp1.EMPTY_STRING;
        jtemp2 = (ProductIdGenerator { }).jinit_ProductIdGenerator_0();
        this.id = jtemp2.getNext();
        this.basicItemId = id;
        jtemp3 = EntryData_getInstance();
        this.enabled = jtemp3.YES;
        this.system = JR_lit("Java");
        this.platform = JR_lit("Android");
        this.specialName = EMPTY_STRING;
        this.version = EMPTY_STRING;
        this.changes = EMPTY_STRING;
        this.licenseFile = EMPTY_STRING;
        this.file = EMPTY_STRING;
        this.size = Long_valueOf(0);
        this.validTime = Long_valueOf(0);
        this.retries = EMPTY_STRING;
      }
      return this;
   }
   DownloadableItem jinit_DownloadableItem_1_HashMap(HashMap hashMap)
   {
      BasicItemData jtemp4;
      EntryData jtemp5;
      StringValidationUtil jtemp6;
      StringValidationUtil jtemp7;
      TimeUtil jtemp8;
      jinit_JObject_0();
      {
        JString value;
        JString validTime;
        this.id = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_ID))));
        jtemp4 = BasicItemData_getInstance();
        this.basicItemId = ((JString)(hashMap.get_(jtemp4.ID)));
        jtemp5 = EntryData_getInstance();
        this.enabled = ((JString)(hashMap.get_(jtemp5.ENABLE)));
        this.system = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_SYSTEM))));
        this.platform = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_PLATFORM))));
        this.specialName = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_SPECIAL_NAME))));
        this.version = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_VERSION))));
        this.changes = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_CHANGES))));
        this.licenseFile = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_LICENSE_FILE))));
        this.file = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_FILE_))));
        value = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_SIZE))));
        jtemp6 = StringValidationUtil_getInstance();
        if (!jtemp6.isEmpty(value)) {
            this.size = Long_valueOfString(value);
        } else {
            this.size = (Long { }).jinit_Long_1(0);
        }
        validTime = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME))));
        jtemp7 = StringValidationUtil_getInstance();
        if (!jtemp7.isEmpty(validTime)) {
            this.validTime = Long_valueOfString(validTime);
        } else {
            JString totalYears;
            JString totalMonths;
            JString totalDays;
            JString totalHours;
            JString totalMinutes;
            JString totalSeconds;
            int64 totalTime;
            totalYears = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME_YEARS))));
            totalMonths = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME_MONTHS))));
            totalDays = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME_DAYS))));
            totalHours = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME_HOURS))));
            totalMinutes = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME_MINUTES))));
            totalSeconds = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME_SECONDS))));
            jtemp8 = TimeUtil_getInstance();
            totalTime = jtemp8.getTotalTime(totalYears, totalMonths, totalDays, totalHours, totalMinutes, totalSeconds);
            this.validTime = (Long { }).jinit_Long_1(totalTime);
        }
        this.retries = ((JString)(hashMap.get_((DownloadItemData_jclinit(), DownloadItemData_RETRIES))));
      }
      return this;
   }
   virtual BasicArrayList toVector()
   {
      Long jtemp9;
      Long jtemp10;
      Long jtemp11;
        Calendar calendar;
        JString time;
        BasicArrayList values;
        calendar = Calendar_getInstance();
        jtemp9 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = jtemp9.toString();
        values = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        values.add(this.getId());
        values.add(this.basicItemId);
        values.add(this.enabled);
        values.add(this.getSpecialName());
        values.add(this.getVersion());
        values.add(this.getChanges());
        values.add(this.getSystem());
        values.add(this.getPlatform());
        values.add(this.getLicenseFile());
        values.add(this.getFile());
        jtemp10 = this.getSize();
        values.add(jtemp10.toString());
        jtemp11 = this.getValidTime();
        values.add(jtemp11.toString());
        values.add(this.getRetries());
        values.add(time);
        values.add(time);
        return values;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp12;
      BasicItemData jtemp13;
      EntryData jtemp14;
      Long jtemp15;
      Long jtemp16;
      Long jtemp17;
      EntryData jtemp18;
        HashMap values;
        Calendar calendar;
        JString time;
        jtemp12 = StdUtil_getInstance();
        values = jtemp12.createHashMap();
        values.put((DownloadItemData_jclinit(), DownloadItemData_ID), this.getId());
        jtemp13 = BasicItemData_getInstance();
        values.put(jtemp13.ID, this.basicItemId);
        jtemp14 = EntryData_getInstance();
        values.put(jtemp14.ENABLE, this.enabled);
        values.put((DownloadItemData_jclinit(), DownloadItemData_SYSTEM), this.getSystem());
        values.put((DownloadItemData_jclinit(), DownloadItemData_PLATFORM), this.getPlatform());
        values.put((DownloadItemData_jclinit(), DownloadItemData_SPECIAL_NAME), this.getSpecialName());
        values.put((DownloadItemData_jclinit(), DownloadItemData_VERSION), this.getVersion());
        values.put((DownloadItemData_jclinit(), DownloadItemData_CHANGES), this.getChanges());
        values.put((DownloadItemData_jclinit(), DownloadItemData_LICENSE_FILE), this.getLicenseFile());
        values.put((DownloadItemData_jclinit(), DownloadItemData_FILE_), this.getFile());
        jtemp15 = this.getSize();
        values.put((DownloadItemData_jclinit(), DownloadItemData_SIZE), jtemp15.toString());
        jtemp16 = this.getValidTime();
        values.put((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME), jtemp16.toString());
        values.put((DownloadItemData_jclinit(), DownloadItemData_RETRIES), this.getRetries());
        calendar = Calendar_getInstance();
        jtemp17 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp17.toString());
        jtemp18 = EntryData_getInstance();
        values.put(jtemp18.LASTMODIFIED, time);
        return values;
   }
   virtual JString getId()
   {
        return this.id;
   }
   virtual JString getSystem()
   {
        return this.system;
   }
   virtual JString getPlatform()
   {
        return this.platform;
   }
   virtual JString getSpecialName()
   {
        return this.specialName;
   }
   virtual JString getVersion()
   {
        return this.version;
   }
   virtual JString getChanges()
   {
        return this.changes;
   }
   virtual JString getLicenseFile()
   {
        return this.licenseFile;
   }
   virtual JString getFile()
   {
        return this.file;
   }
   virtual Long getSize()
   {
        return this.size;
   }
   virtual Long getValidTime()
   {
        return this.validTime;
   }
   virtual JString getRetries()
   {
        return this.retries;
   }
};


void DownloadableItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


