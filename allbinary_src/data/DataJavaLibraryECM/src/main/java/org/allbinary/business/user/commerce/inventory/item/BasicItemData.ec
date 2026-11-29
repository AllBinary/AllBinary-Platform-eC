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

public class BasicItemData : JObject
{
public:
   JString ITEM;
   JString TOTAL;
   JString ID;
   JString NUMBER;
   JString INBASKETS;
   JString WEIGHT;
   JString NEWORUSED;
   JString SUMMARY;
   JString DISTRIBUTOR;
   JString IDUSEDBYDISTRIBUTOR;
   JString PRODUCEDBY;
   JString PRODUCTIONDATE;
   JString STARTPRODUCTIONDATE;
   JString DESCRIPTION;
   JString KEYWORDS;
   JString CATEGORY;
   JString TYPE;
   JString IMAGE;
   JString SMALLIMAGE;
   JString MEDIUMIMAGE;
   JString LARGEIMAGE;
   JString PRICE;
   JString COMMENT;
   JString CUSTOMS;
   JString DOWNLOADS;
   JString GROUPS;
   JString OPTIONS;
   JString PERMISSIONS;
   JString SPECIALS;

   void jfields_BasicItemData()
   {
    this.ITEM = JR_lit("BASICITEM");
    this.TOTAL = JR_lit("BASICITEM_TOTAL");
    this.ID = JR_lit("BASICITEM_ID");
    this.NUMBER = JR_lit("BASICITEM_NUMBER");
    this.INBASKETS = JR_lit("BASICITEM_IN_BASKETS");
    this.WEIGHT = JR_lit("BASICITEM_WEIGHT");
    this.NEWORUSED = JR_lit("BASICITEM_NEW_OR_USED");
    this.SUMMARY = JR_lit("BASICITEM_SUMMARY");
    this.DISTRIBUTOR = JR_lit("BASICITEM_DISTRIBUTOR");
    this.IDUSEDBYDISTRIBUTOR = JR_lit("BASICITEM_IDUSEDBYDISTRIBUTOR");
    this.PRODUCEDBY = JR_lit("BASICITEM_PRODUCEDBY");
    this.PRODUCTIONDATE = JR_lit("BASICITEM_PRODUCTIONDATE");
    this.STARTPRODUCTIONDATE = JR_lit("BASICITEM_STARTPRODUCTIONDATE");
    this.DESCRIPTION = JR_lit("BASICITEM_DESCRIPTION");
    this.KEYWORDS = JR_lit("BASICITEM_KEYWORDS");
    this.CATEGORY = JR_lit("BASICITEM_CATEGORY");
    this.TYPE = JR_lit("BASICITEM_TYPE");
    this.IMAGE = JR_lit("BASICITEM_IMG");
    this.SMALLIMAGE = JR_lit("BASICITEM_SMALL_IMG");
    this.MEDIUMIMAGE = JR_lit("BASICITEM_MEDIUM_IMG");
    this.LARGEIMAGE = JR_lit("BASICITEM_LARGE_IMG");
    this.PRICE = JR_lit("BASICITEM_PRICE");
    this.COMMENT = JR_lit("BASICITEM_COMMENT");
    this.CUSTOMS = JR_lit("BASICITEM_CUSTOMS");
    this.DOWNLOADS = JR_lit("BASICITEM_DOWNLOADS");
    this.GROUPS = JR_lit("BASICITEM_GROUPS");
    this.OPTIONS = JR_lit("BASICITEM_OPTIONS");
    this.PERMISSIONS = JR_lit("BASICITEM_PERMISSIONS");
    this.SPECIALS = JR_lit("BASICITEM_SPECIALS");
   }

   BasicItemData jinit_BasicItemData_0()
   {
      jinit_JObject_0();
      jfields_BasicItemData();
      return this;
   }
};

BasicItemData BasicItemData_instance;

void BasicItemData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicItemData_instance = (BasicItemData { }).jinit_BasicItemData_0();
}

BasicItemData BasicItemData_getInstance()
{
        return (BasicItemData_jclinit(), BasicItemData_instance);
}


