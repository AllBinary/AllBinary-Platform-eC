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
import "DownloadableItem"
import "AbTagData"
import "HelperTag"
import "InventoryItemViewParentTagHelper"
import "DownloadableInventoryItemView"
import "HashMap"
import "PageContext"
import "BasicArrayList"
import "DownloadItemsEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonSeps"

public class DownloadItemsRequestHelper : ModifyTable
{
public:
   LogUtil logUtil;
   DownloadableItem downloadableItem;

   void jfields_DownloadItemsRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   DownloadItemsRequestHelper jinit_DownloadItemsRequestHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_ModifyTable_0();
      jfields_DownloadItemsRequestHelper();
      {
        HelperTag inventoryTag;
        InventoryItemViewParentTagHelper inventoryItemViewParentTagHelper;
        DownloadableInventoryItemView downloadableInventoryItemView;
        inventoryTag = ((HelperTag)(hashMap.get_((AbTagData_jclinit(), AbTagData_PARENT))));
        inventoryItemViewParentTagHelper = InventoryItemViewParentTagHelper_getInstance();
        downloadableInventoryItemView = inventoryItemViewParentTagHelper.getDownloadableInventoryItemView(inventoryTag);
        this.downloadableItem = downloadableInventoryItemView.getDownloadableItem();
      }
      return this;
   }
   virtual JString insert()
   {
      DownloadItemsEntity jtemp1;
      DownloadItemsEntityFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList vector;
            JString success;
            vector = this.downloadableItem.toVector();
            jtemp2 = DownloadItemsEntityFactory_getInstance();
            jtemp1 = jtemp2.getDownloadItemsEntityInstance();
            jtemp1.insert(vector);
            success = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Successfully inserted ")), JR_ofObject(this.downloadableItem.getId()))), JR_ofString(JR_lit(" into downloaditems table")));
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("insert()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed to insert ")), JR_ofObject(this.downloadableItem.getId()))), JR_ofString(JR_lit(" into downloaditems table")));
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("inserts()"), e);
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
      DownloadItemsEntity jtemp5;
      DownloadItemsEntityFactory jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString success;
            jtemp6 = DownloadItemsEntityFactory_getInstance();
            jtemp5 = jtemp6.getDownloadItemsEntityInstance();
            jtemp5.delete_(this.downloadableItem.getId());
            success = JR_lit("Successfully deleted");
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("delete()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to delete");
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("delete()"), e);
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
      DownloadItemsEntity jtemp9;
      DownloadItemsEntityFactory jtemp10;
      LogConfigTypeFactory jtemp11;
      CommonSeps jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString success;
            HashMap values;
            success = JR_lit("Update Successful");
            values = this.downloadableItem.toHashMap();
            jtemp10 = DownloadItemsEntityFactory_getInstance();
            jtemp9 = jtemp10.getDownloadItemsEntityInstance();
            jtemp9.update(values);
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLTAGS)) {
                jtemp12 = CommonSeps_getInstance();
                this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofObject(this.downloadableItem.getId()), JR_ofString(jtemp12.SPACE))), JR_ofString(success)), this, JR_lit("update()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_concat(JR_ofString(JR_lit("Failed to update: ")), JR_ofObject(this.downloadableItem.getId()));
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void DownloadItemsRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


