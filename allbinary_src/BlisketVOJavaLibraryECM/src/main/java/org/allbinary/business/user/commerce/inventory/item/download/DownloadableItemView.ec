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
import "DomNodeInterface"
import "LogUtil"
import "CommonStrings"
import "DownloadableItem"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HashMap"
import "Calendar"
import "DownloadItemData"
import "Set"
import "Node"
import "StringUtil"
import "ModDomHelper"
import "Document"

public class DownloadableItemView : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   DownloadableItem downloadableItem;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_DownloadableItemView()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   DownloadableItemView jinit_DownloadableItemView_1(DownloadableItem downloadableItem)
   {
      jinit_JObject_0();
      jfields_DownloadableItemView();
      {
        this.downloadableItem = downloadableItem;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp1;
        HashMap hashMap;
        int64 totalTime;
        Calendar calendar;
        int year;
        int month;
        int day;
        int hour;
        int minute;
        int second;
        int yearDelta;
        int monthDelta;
        int dayDelta;
        int hourDelta;
        int minuteDelta;
        int secondDelta;
        JObject keySet;
        Node node;
        StringUtil stringUtil;
        JObject * nameArray;
        int size;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("toXmlNode"));
        }
        hashMap = this.downloadableItem.toHashMap();
        
        totalTime = this.downloadableItem.getValidTime().longValue();
        calendar = Calendar_getInstance();
        year = calendar.get_((Calendar_jclinit(), Calendar_YEAR));
        month = calendar.get_((Calendar_jclinit(), Calendar_MONTH));
        day = calendar.get_((Calendar_jclinit(), Calendar_DAY_OF_MONTH));
        hour = calendar.get_((Calendar_jclinit(), Calendar_HOUR));
        minute = calendar.get_((Calendar_jclinit(), Calendar_MINUTE));
        second = calendar.get_((Calendar_jclinit(), Calendar_SECOND));
        calendar.setTimeInMillis(calendar.getTimeInMillis() + totalTime);
        yearDelta = calendar.get_((Calendar_jclinit(), Calendar_YEAR));
        monthDelta = calendar.get_((Calendar_jclinit(), Calendar_MONTH));
        dayDelta = calendar.get_((Calendar_jclinit(), Calendar_DAY_OF_MONTH));
        hourDelta = calendar.get_((Calendar_jclinit(), Calendar_HOUR));
        minuteDelta = calendar.get_((Calendar_jclinit(), Calendar_MINUTE));
        secondDelta = calendar.get_((Calendar_jclinit(), Calendar_SECOND));
        hashMap.put((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME_YEARS), Integer_valueOf_1(yearDelta - year));
        hashMap.put((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME_MONTHS), Integer_valueOf_1(monthDelta - month));
        hashMap.put((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME_DAYS), Integer_valueOf_1(dayDelta - day));
        hashMap.put((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME_HOURS), Integer_valueOf_1(hourDelta - hour));
        hashMap.put((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME_MINUTES), Integer_valueOf_1(minuteDelta - minute));
        hashMap.put((DownloadItemData_jclinit(), DownloadItemData_VALID_TIME_SECONDS), Integer_valueOf_1(secondDelta - second));
        keySet = hashMap.keySet();
        node = document.createElement((DownloadItemData_jclinit(), DownloadItemData_NAME));
        stringUtil = StringUtil_getInstance();
        nameArray = ((void (*)(void *))JR_method(keySet, "toArray"))(keySet);
        size = JR_len(nameArray);
        { int index; for (index = 0; index < size; index++) {
            JString name;
            JString value;
            name = ((JString)(nameArray[index]));
            value = ((JString)(hashMap.get_(name)));
            value = stringUtil.getNonNull(value);
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, name, value));
        } }
        return node;
   }
   virtual Document toXmlDoc()
   {
        return null;
   }
   virtual JString view()
   {
        return null;
   }
};


void DownloadableItemView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


