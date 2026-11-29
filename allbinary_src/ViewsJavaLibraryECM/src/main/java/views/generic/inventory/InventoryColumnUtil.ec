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
// package views.generic.inventory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicItemData"
import "BasicArrayListD"
import "BasicArrayList"
import "HashMap"
import "StringValidationUtil"
import "InventoryEntity"

public class InventoryColumnUtil : JObject
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;

   void jfields_InventoryColumnUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }

   InventoryColumnUtil jinit_InventoryColumnUtil_0()
   {
      jinit_JObject_0();
      jfields_InventoryColumnUtil();
      return this;
   }
   virtual BasicArrayList getColumnWhereLike(InventoryEntity inventoryEntity, JString category, JString column)
   {
      StringValidationUtil jtemp1;
        BasicArrayList keywords;
        BasicArrayList vectorOfHashMaps;
        int size;
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Start Category: ")), JR_ofString(category)), this, JR_lit("getKeywords"));
        keywords = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        vectorOfHashMaps = inventoryEntity.getAllRows();
        size = vectorOfHashMaps.size();
        { int index; for (index = 0; index < size; index++) {
            HashMap hashMap;
            JString categoryName;
            hashMap = ((HashMap)(vectorOfHashMaps.get_(index)));
            categoryName = ((JString)(hashMap.get_(this.basicItemData.CATEGORY)));
            jtemp1 = StringValidationUtil_getInstance();
            if (!jtemp1.isEmpty(categoryName) && categoryName.startsWith_1(category)) {
                keywords.add(hashMap.get_(column));
            }
        } }
        return keywords;
   }
};

InventoryColumnUtil InventoryColumnUtil_instance;

void InventoryColumnUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InventoryColumnUtil_instance = (InventoryColumnUtil { }).jinit_InventoryColumnUtil_0();
}

InventoryColumnUtil InventoryColumnUtil_getInstance()
{
        return (InventoryColumnUtil_jclinit(), InventoryColumnUtil_instance);
}


