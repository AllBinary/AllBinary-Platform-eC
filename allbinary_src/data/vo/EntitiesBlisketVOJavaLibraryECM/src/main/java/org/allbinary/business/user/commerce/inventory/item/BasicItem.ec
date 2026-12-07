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
// package org.allbinary.business.user.commerce.inventory.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ItemInterface"
import "LogUtil"
import "CommonStrings"
import "BasicItemData"
import "Money"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "EntryData"
import "HashMap"
import "MoneyException"
import "StringUtil"
import "ProductIdGenerator"
import "CommonPhoneStrings"
import "StringValidationUtil"
import "StdUtil"
import "Calendar"
import "BasicArrayListD"
import "BasicArrayList"

public class BasicItem : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicItemData basicItemData;
   JString itemId;
   JString number;
   JString inBaskets;
   JString weight;
   JString enabled;
   JString newOrUsed;
   JString summary;
   JString distributor;
   JString idUsedByDistributor;
   JString producedBy;
   JString productionDate;
   JString startProductionDate;
   JString description;
   JString keywords;
   JString category;
   JString type;
   JString smallImage;
   JString mediumImage;
   JString largeImage;
   Money price;
   JString comment;
   JString customs;
   JString downloads;
   JString groups;
   JString options;
   JString permissions;
   JString specials;
   bool downloadable;
   JString timeEntered;
   JString lastModified;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ItemInterface") || !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }

   void jfields_BasicItem()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }
   BasicItem jinit_BasicItem_1(HashMap itemHashMap)
   {
      LogConfigTypeFactory jtemp1;
      EntryData jtemp2;
      EntryData jtemp3;
      EntryData jtemp4;
      jinit_JObject_0();
      jfields_BasicItem();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("Constructor(HashMap)"));
        }
        this.itemId = ((JString)(itemHashMap.get_(this.basicItemData.ID)));
        this.number = ((JString)(itemHashMap.get_(this.basicItemData.NUMBER)));
        this.inBaskets = ((JString)(itemHashMap.get_(this.basicItemData.INBASKETS)));
        this.weight = ((JString)(itemHashMap.get_(this.basicItemData.WEIGHT)));
        jtemp2 = EntryData_getInstance();
        this.enabled = ((JString)(itemHashMap.get_(jtemp2.ENABLE)));
        this.newOrUsed = ((JString)(itemHashMap.get_(this.basicItemData.NEWORUSED)));
        this.summary = ((JString)(itemHashMap.get_(this.basicItemData.SUMMARY)));
        this.distributor = ((JString)(itemHashMap.get_(this.basicItemData.DISTRIBUTOR)));
        this.idUsedByDistributor = ((JString)(itemHashMap.get_(this.basicItemData.IDUSEDBYDISTRIBUTOR)));
        this.producedBy = ((JString)(itemHashMap.get_(this.basicItemData.PRODUCEDBY)));
        this.productionDate = ((JString)(itemHashMap.get_(this.basicItemData.PRODUCTIONDATE)));
        this.startProductionDate = ((JString)(itemHashMap.get_(this.basicItemData.STARTPRODUCTIONDATE)));
        this.description = ((JString)(itemHashMap.get_(this.basicItemData.DESCRIPTION)));
        this.keywords = ((JString)(itemHashMap.get_(this.basicItemData.KEYWORDS)));
        this.category = ((JString)(itemHashMap.get_(this.basicItemData.CATEGORY)));
        this.type = ((JString)(itemHashMap.get_(this.basicItemData.TYPE)));
        this.smallImage = ((JString)(itemHashMap.get_(this.basicItemData.SMALLIMAGE)));
        this.mediumImage = ((JString)(itemHashMap.get_(this.basicItemData.MEDIUMIMAGE)));
        this.largeImage = ((JString)(itemHashMap.get_(this.basicItemData.LARGEIMAGE)));
        jtemp3 = EntryData_getInstance();
        this.timeEntered = ((JString)(itemHashMap.get_(jtemp3.TIMECREATED)));
        jtemp4 = EntryData_getInstance();
        this.lastModified = ((JString)(itemHashMap.get_(jtemp4.LASTMODIFIED)));
        this.price = (Money { }).jinit_Money_1_String(((JString)(itemHashMap.get_(this.basicItemData.PRICE))));
        this.comment = ((JString)(itemHashMap.get_(this.basicItemData.COMMENT)));
        this.customs = ((JString)(itemHashMap.get_(this.basicItemData.CUSTOMS)));
        this.setDownloads(((JString)(itemHashMap.get_(this.basicItemData.DOWNLOADS))));
        this.groups = ((JString)(itemHashMap.get_(this.basicItemData.GROUPS)));
        this.options = ((JString)(itemHashMap.get_(this.basicItemData.OPTIONS)));
        this.permissions = ((JString)(itemHashMap.get_(this.basicItemData.PERMISSIONS)));
        this.specials = ((JString)(itemHashMap.get_(this.basicItemData.SPECIALS)));
      }
      return this;
   }
   BasicItem jinit_BasicItem_0()
   {
      LogConfigTypeFactory jtemp5;
      StringUtil jtemp6;
      ProductIdGenerator jtemp7;
      CommonPhoneStrings jtemp8;
      jinit_JObject_0();
      jfields_BasicItem();
      {
        JString EMPTY;
        jtemp5 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        jtemp6 = StringUtil_getInstance();
        EMPTY = jtemp6.EMPTY_STRING;
        jtemp7 = (ProductIdGenerator { }).jinit_ProductIdGenerator_0();
        this.itemId = jtemp7.getNext();
        jtemp8 = CommonPhoneStrings_getInstance();
        this.number = jtemp8.ZERO;
        this.inBaskets = EMPTY;
        this.weight = EMPTY;
        this.enabled = EMPTY;
        this.newOrUsed = EMPTY;
        this.summary = EMPTY;
        this.distributor = EMPTY;
        this.idUsedByDistributor = EMPTY;
        this.producedBy = EMPTY;
        this.productionDate = EMPTY;
        this.startProductionDate = EMPTY;
        this.description = EMPTY;
        this.keywords = EMPTY;
        this.category = EMPTY;
        this.type = EMPTY;
        this.smallImage = EMPTY;
        this.mediumImage = EMPTY;
        this.largeImage = EMPTY;
        this.timeEntered = EMPTY;
        this.lastModified = EMPTY;
        this.price = (Money { }).jinit_Money_0();
        this.comment = EMPTY;
        this.customs = EMPTY;
        this.setDownloads(EMPTY);
        this.groups = EMPTY;
        this.options = EMPTY;
        this.permissions = EMPTY;
        this.specials = EMPTY;
      }
      return this;
   }
   virtual void setId(JString itemId)
   {
        this.itemId = itemId;
   }
   virtual void setNumber(JString number)
   {
        this.number = number;
   }
   virtual void setInBaskets(JString value)
   {
        this.inBaskets = value;
   }
   virtual void setWeight(JString value)
   {
        this.weight = value;
   }
   virtual void setNewOrUsed(JString value)
   {
        this.newOrUsed = value;
   }
   virtual void setSummary(JString value)
   {
        this.summary = value;
   }
   virtual void setDistributor(JString value)
   {
        this.distributor = value;
   }
   virtual void setIdUsedByDistributor(JString value)
   {
        this.idUsedByDistributor = value;
   }
   virtual void setProducedBy(JString value)
   {
        this.producedBy = value;
   }
   virtual void setProductionDate(JString value)
   {
        this.productionDate = value;
   }
   virtual void setStartProductionDate(JString value)
   {
        this.startProductionDate = value;
   }
   virtual void setDescription(JString value)
   {
        this.description = value;
   }
   virtual void setKeywords(JString value)
   {
        this.keywords = value;
   }
   virtual void setCategory(JString value)
   {
        this.category = value;
   }
   virtual void setType(JString value)
   {
        this.type = value;
   }
   virtual void setSmallImage(JString value)
   {
        this.smallImage = value;
   }
   virtual void setMediumImage(JString value)
   {
        this.mediumImage = value;
   }
   virtual void setLargeImage(JString value)
   {
        this.largeImage = value;
   }
   virtual void setTimeEntered(JString value)
   {
        this.timeEntered = value;
   }
   virtual void setLastModified(JString value)
   {
        this.lastModified = value;
   }
   virtual void setPrice(Money value)
   {
        this.price = value;
   }
   virtual void setComment(JString value)
   {
        this.comment = value;
   }
   virtual void setCustoms(JString value)
   {
        this.customs = value;
   }
   virtual void setDownloads(JString value)
   {
      StringValidationUtil jtemp9;
        this.downloads = value;
        jtemp9 = StringValidationUtil_getInstance();
        if (!jtemp9.isEmpty(this.downloads)) {
            Integer downloadInteger;
            downloadInteger = Integer_valueOfString(this.downloads);
            if (downloadInteger.intValue() != 0) {
                this.setDownloadable(true);
            }
        }
   }
   virtual void setGroups(JString value)
   {
        this.groups = value;
   }
   virtual void setOptions(JString value)
   {
        this.options = value;
   }
   virtual void setPermissions(JString value)
   {
        this.permissions = value;
   }
   virtual void setSpecials(JString value)
   {
        this.specials = value;
   }
   virtual void setEnabled(JString value)
   {
        this.enabled = value;
   }
   virtual JString getId()
   {
        return this.itemId;
   }
   virtual JString getNumber()
   {
        return this.number;
   }
   virtual JString getInBaskets()
   {
        return this.inBaskets;
   }
   virtual JString getWeight()
   {
        return this.weight;
   }
   virtual JString getNewOrUsed()
   {
        return this.newOrUsed;
   }
   virtual JString getSummary()
   {
        return this.summary;
   }
   virtual JString getDistributor()
   {
        return this.distributor;
   }
   virtual JString getIdUsedByDistributor()
   {
        return this.idUsedByDistributor;
   }
   virtual JString getProducedBy()
   {
        return this.producedBy;
   }
   virtual JString getProductionDate()
   {
        return this.productionDate;
   }
   virtual JString getStartProductionDate()
   {
        return this.startProductionDate;
   }
   virtual JString getDescription()
   {
        return this.description;
   }
   virtual JString getKeywords()
   {
        return this.keywords;
   }
   virtual JString getCategory()
   {
        return this.category;
   }
   virtual JString getType()
   {
        return this.type;
   }
   virtual JString getSmallImage()
   {
        return this.smallImage;
   }
   virtual JString getMediumImage()
   {
        return this.mediumImage;
   }
   virtual JString getLargeImage()
   {
        return this.largeImage;
   }
   virtual JString getTimeEntered()
   {
        return this.timeEntered;
   }
   virtual JString getLastModified()
   {
        return this.lastModified;
   }
   virtual Money getPrice()
   {
        return this.price;
   }
   virtual JString getComment()
   {
        return this.comment;
   }
   virtual JString getCustoms()
   {
        return this.customs;
   }
   virtual JString getDownloads()
   {
        return this.downloads;
   }
   virtual JString getGroups()
   {
        return this.groups;
   }
   virtual JString getOptions()
   {
        return this.options;
   }
   virtual JString getPermissions()
   {
        return this.permissions;
   }
   virtual JString getSpecials()
   {
        return this.specials;
   }
   virtual void setDownloadable(bool downloadable)
   {
        this.downloadable = downloadable;
   }
   virtual bool isDownloadable()
   {
        return this.downloadable;
   }
   virtual JString getEnabled()
   {
        return this.enabled;
   }
   virtual Money getTotal()
   {
      Integer jtemp10;
        Money itemTotal;
        itemTotal = (Money { }).jinit_Money_1_Money(this.price);
        jtemp10 = (Integer { }).jinit_Integer_1_String(this.number);
        itemTotal.multiply_1_Float(jtemp10.intValue());
        return itemTotal;
   }
   virtual HashMap toHashMap()
   {
      LogConfigTypeFactory jtemp11;
      StdUtil jtemp12;
      EntryData jtemp13;
      Long jtemp14;
      EntryData jtemp15;
        HashMap hashMap;
        Calendar calendar;
        JString time;
        jtemp11 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("toHashMap"));
        }
        jtemp12 = StdUtil_getInstance();
        hashMap = jtemp12.createHashMap();
        hashMap.put(this.basicItemData.ID, this.itemId);
        hashMap.put(this.basicItemData.NUMBER, this.number);
        hashMap.put(this.basicItemData.INBASKETS, this.inBaskets);
        hashMap.put(this.basicItemData.WEIGHT, this.weight);
        jtemp13 = EntryData_getInstance();
        hashMap.put(jtemp13.ENABLE, this.enabled);
        hashMap.put(this.basicItemData.NEWORUSED, this.newOrUsed);
        hashMap.put(this.basicItemData.SUMMARY, this.summary);
        hashMap.put(this.basicItemData.DISTRIBUTOR, this.distributor);
        hashMap.put(this.basicItemData.IDUSEDBYDISTRIBUTOR, this.idUsedByDistributor);
        hashMap.put(this.basicItemData.PRODUCEDBY, this.producedBy);
        hashMap.put(this.basicItemData.PRODUCTIONDATE, this.productionDate);
        hashMap.put(this.basicItemData.STARTPRODUCTIONDATE, this.startProductionDate);
        hashMap.put(this.basicItemData.DESCRIPTION, this.description);
        hashMap.put(this.basicItemData.KEYWORDS, this.keywords);
        hashMap.put(this.basicItemData.CATEGORY, this.category);
        hashMap.put(this.basicItemData.TYPE, this.type);
        hashMap.put(this.basicItemData.SMALLIMAGE, this.smallImage);
        hashMap.put(this.basicItemData.MEDIUMIMAGE, this.mediumImage);
        hashMap.put(this.basicItemData.LARGEIMAGE, this.largeImage);
        calendar = Calendar_getInstance();
        jtemp14 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = jtemp14.toString();
        jtemp15 = EntryData_getInstance();
        hashMap.put(jtemp15.LASTMODIFIED, time);
        hashMap.put(this.basicItemData.PRICE, this.price.toString());
        hashMap.put(this.basicItemData.COMMENT, this.comment);
        hashMap.put(this.basicItemData.CUSTOMS, this.customs);
        hashMap.put(this.basicItemData.DOWNLOADS, this.getDownloads());
        hashMap.put(this.basicItemData.GROUPS, this.groups);
        hashMap.put(this.basicItemData.OPTIONS, this.options);
        hashMap.put(this.basicItemData.PERMISSIONS, this.permissions);
        hashMap.put(this.basicItemData.SPECIALS, this.specials);
        return hashMap;
   }
   virtual BasicArrayList toVector()
   {
      LogConfigTypeFactory jtemp16;
      Long jtemp17;
        BasicArrayList values;
        Calendar calendar;
        JString time;
        jtemp16 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("toVector"));
        }
        values = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        values.add(this.itemId);
        values.add(this.number);
        values.add(this.inBaskets);
        values.add(this.weight);
        values.add(this.enabled);
        values.add(this.newOrUsed);
        values.add(this.summary);
        values.add(this.distributor);
        values.add(this.idUsedByDistributor);
        values.add(this.producedBy);
        values.add(this.productionDate);
        values.add(this.startProductionDate);
        values.add(this.description);
        values.add(this.keywords);
        values.add(this.category);
        values.add(this.type);
        values.add(this.getSmallImage());
        values.add(this.getMediumImage());
        values.add(this.getLargeImage());
        calendar = Calendar_getInstance();
        jtemp17 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = jtemp17.toString();
        values.add(time);
        values.add(time);
        values.add(this.price.toString());
        values.add(this.comment);
        values.add(this.customs);
        values.add(this.getDownloads());
        values.add(this.groups);
        values.add(this.options);
        values.add(this.permissions);
        values.add(this.specials);
        return values;
   }
   virtual JObject getKey()
   {
        return ((JObject)(this.getId()));
   }
};


void BasicItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


