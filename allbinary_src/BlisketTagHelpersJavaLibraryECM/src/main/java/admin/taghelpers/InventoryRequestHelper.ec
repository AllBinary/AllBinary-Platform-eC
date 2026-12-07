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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ModifyTable"
import "LogUtil"
import "BasicItemData"
import "ItemInterface"
import "AbTagData"
import "HelperTag"
import "InventoryItemViewParentTagHelper"
import "InventoryItemView"
import "HashMap"
import "PageContext"
import "TableMappingInterface"
import "BasicArrayList"
import "InventoryEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"

public class InventoryRequestHelper : ModifyTable
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   JObject itemInterface;

   void jfields_InventoryRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }
   InventoryRequestHelper jinit_InventoryRequestHelper_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      InventoryItemViewParentTagHelper jtemp1;
      jinit_ModifyTable_0();
      jfields_InventoryRequestHelper();
      {
        HelperTag inventoryTag;
        InventoryItemView itemView;
        inventoryTag = ((HelperTag)(propertiesHashMap.get_((AbTagData_jclinit(), AbTagData_PARENT))));
        jtemp1 = InventoryItemViewParentTagHelper_getInstance();
        itemView = jtemp1.getInventoryItemView(inventoryTag);
        this.itemInterface = itemView.getItemInterface();
      }
      return this;
   }
   virtual JString insert()
   {
      InventoryEntity jtemp2;
      InventoryEntityFactory jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject dataMappingInterface;
            BasicArrayList values;
            JString success;
            dataMappingInterface = ((JObject)(this.getItemInterface()));
            values = ((BasicArrayList)((void * (*)(void *))JR_method(dataMappingInterface, "toVector"))(dataMappingInterface));
            jtemp3 = InventoryEntityFactory_getInstance();
            jtemp2 = jtemp3.getInventoryEntityInstance();
            jtemp2.insert(values);
            success = JR_lit("Successfully Added Product");
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("insert()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to add item to Inventory");
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("insert()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString delete_()
   {
      InventoryEntity jtemp6;
      InventoryEntityFactory jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject dataMappingInterface;
            JString id;
            StringMaker stringBuffer;
            JString success;
            dataMappingInterface = ((JObject)(this.getItemInterface()));
            id = ((JString)(((JObject)((void * (*)(void *))JR_method(dataMappingInterface, "getKey"))(dataMappingInterface))));
            jtemp7 = InventoryEntityFactory_getInstance();
            jtemp6 = jtemp7.getInventoryEntityInstance();
            jtemp6.deleteWhere_2(this.basicItemData.ID, id);
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Successfully Removed the item with "));
            stringBuffer.append(this.basicItemData.ID);
            stringBuffer.append(JR_lit("="));
            stringBuffer.append(id);
            stringBuffer.append(JR_lit(" from to the Inventory table"));
            success = stringBuffer.toString();
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLTAGS)) {
                this.logUtil.putF(success, this, this.tagStrings.DO_START_TAG);
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to remove item with from Inventory");
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.tagStrings.DO_START_TAG, e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString update()
   {
      LogConfigTypeFactory jtemp10;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString success;
            this.delete_();
            this.insert();
            success = JR_lit("Item Successfully Updated");
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("update()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed To Update Item");
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JObject getItemInterface()
   {
        return this.itemInterface;
   }
};


void InventoryRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


