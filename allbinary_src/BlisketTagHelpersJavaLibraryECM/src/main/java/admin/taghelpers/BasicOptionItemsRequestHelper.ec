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
import "HttpServletRequest"
import "BasicArrayList"
import "HashMap"
import "PageContext"
import "BasicArrayListD"
import "BasicOptionItemData"
import "EntryData"
import "StdUtil"
import "Calendar"
import "BasicOptionItemsEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "CommonSeps"

public class BasicOptionItemsRequestHelper : ModifyTable
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   HttpServletRequest request;
   JString id;
   JString optionOneTitle;
   JString defaultOptionItem;
   JString defaultOptionValue;
   BasicArrayList optionItem;
   BasicArrayList optionValue;
   JString timeEntered;
   JString lastModified;

   void jfields_BasicOptionItemsRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }
   BasicOptionItemsRequestHelper jinit_BasicOptionItemsRequestHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_ModifyTable_0();
      jfields_BasicOptionItemsRequestHelper();
      {
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        this.getFormData();
      }
      return this;
   }
   virtual void getFormData()
   {
      EntryData jtemp1;
      EntryData jtemp2;
        this.optionItem = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.optionValue = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.id = this.request.getParameter(this.basicItemData.ID);
        this.optionOneTitle = this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_TITLE));
        this.defaultOptionItem = this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_DEFAULT_OPTION_ITEM));
        this.defaultOptionValue = this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_DEFAULT_OPTION_VALUE));
        this.optionItem.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_ONE_ITEM)));
        this.optionValue.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_ONE_VALUE)));
        this.optionItem.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_TWO_ITEM)));
        this.optionValue.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_TWO_VALUE)));
        this.optionItem.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_THREE_ITEM)));
        this.optionValue.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_THREE_VALUE)));
        this.optionItem.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_FOUR_ITEM)));
        this.optionValue.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_FOUR_VALUE)));
        this.optionItem.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_FIVE_ITEM)));
        this.optionValue.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_FIVE_VALUE)));
        this.optionItem.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_SIX_ITEM)));
        this.optionValue.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_SIX_VALUE)));
        this.optionItem.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_SEVEN_ITEM)));
        this.optionValue.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_SEVEN_VALUE)));
        this.optionItem.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_EIGHT_ITEM)));
        this.optionValue.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_EIGHT_VALUE)));
        this.optionItem.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_NINE_ITEM)));
        this.optionValue.add(this.request.getParameter((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_NINE_VALUE)));
        jtemp1 = EntryData_getInstance();
        this.timeEntered = this.request.getParameter(jtemp1.TIMECREATED);
        jtemp2 = EntryData_getInstance();
        this.lastModified = this.request.getParameter(jtemp2.LASTMODIFIED);
   }
   HashMap getHashMap()
   {
      StdUtil jtemp3;
      Long jtemp4;
      EntryData jtemp5;
        HashMap values;
        Calendar calendar;
        JString time;
        jtemp3 = StdUtil_getInstance();
        values = jtemp3.createHashMap();
        values.put(this.basicItemData.ID, this.id);
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_ONE_ITEM), this.optionItem.get_(0));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_ONE_VALUE), this.optionValue.get_(0));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_TWO_ITEM), this.optionItem.get_(1));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_TWO_VALUE), this.optionValue.get_(1));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_THREE_ITEM), this.optionItem.get_(2));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_THREE_VALUE), this.optionValue.get_(2));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_FOUR_ITEM), this.optionItem.get_(3));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_FOUR_VALUE), this.optionValue.get_(3));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_FIVE_ITEM), this.optionItem.get_(4));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_FIVE_VALUE), this.optionValue.get_(4));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_SIX_ITEM), this.optionItem.get_(5));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_SIX_VALUE), this.optionValue.get_(5));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_SEVEN_ITEM), this.optionItem.get_(6));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_SEVEN_VALUE), this.optionValue.get_(6));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_EIGHT_ITEM), this.optionItem.get_(7));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_EIGHT_VALUE), this.optionValue.get_(7));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_NINE_ITEM), this.optionItem.get_(8));
        values.put((BasicOptionItemData_jclinit(), BasicOptionItemData_OPTION_ONE_NINE_VALUE), this.optionValue.get_(8));
        calendar = Calendar_getInstance();
        jtemp4 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp4.toString());
        jtemp5 = EntryData_getInstance();
        values.put(jtemp5.LASTMODIFIED, time);
        return values;
   }
   virtual JString insert()
   {
      Long jtemp6;
      BasicOptionItemsEntity jtemp7;
      BasicOptionItemsEntityFactory jtemp8;
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Calendar calendar;
            JString time;
            BasicArrayList values;
            int size;
            JString success;
            calendar = Calendar_getInstance();
            jtemp6 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = JString_copy(jtemp6.toString());
            values = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            values.add(this.id);
            size = this.optionValue.size();
            { int index; for (index = 0; index < size; index++) {
                values.add(this.optionValue.get_(index));
                values.add(this.optionItem.get_(index));
            } }
            values.add(time);
            values.add(time);
            jtemp8 = BasicOptionItemsEntityFactory_getInstance();
            jtemp7 = jtemp8.getBasicOptionItemsEntityInstance();
            jtemp7.insert(values);
            success = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Successfully inserted ")), JR_ofString(this.id))), JR_ofString(JR_lit(" into items table")));
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("insert()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed to insert ")), JR_ofString(this.id))), JR_ofString(JR_lit(" into items table")));
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLTAGSERROR)) {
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
      BasicOptionItemsEntity jtemp11;
      BasicOptionItemsEntityFactory jtemp12;
      LogConfigTypeFactory jtemp13;
      LogConfigTypeFactory jtemp14;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString success;
            jtemp12 = BasicOptionItemsEntityFactory_getInstance();
            jtemp11 = jtemp12.getBasicOptionItemsEntityInstance();
            jtemp11.delete_(this.id);
            success = JR_lit("Successfully deleted");
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLTAGS)) {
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
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.SQLTAGSERROR)) {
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
      BasicOptionItemsEntity jtemp15;
      BasicOptionItemsEntityFactory jtemp16;
      LogConfigTypeFactory jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      CommonSeps jtemp22;
      LogConfigTypeFactory jtemp23;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString success;
            HashMap values;
            success = JR_lit("Update Pricing Successful");
            values = this.getHashMap();
            jtemp16 = BasicOptionItemsEntityFactory_getInstance();
            jtemp15 = jtemp16.getBasicOptionItemsEntityInstance();
            jtemp15.update(values);
            jtemp17 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.SQLTAGS)) {
                jtemp22 = CommonSeps_getInstance();
                jtemp21 = (StringMaker { }).jinit_StringMaker_0();
                jtemp20 = jtemp21.append(this.id);
                jtemp19 = jtemp20.append(jtemp22.SPACE);
                jtemp18 = jtemp19.append(success);
                this.logUtil.putF(jtemp18.toString(), this, JR_lit("update()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_concat(JR_ofString(JR_lit("Failed to update: ")), JR_ofString(this.id));
            jtemp23 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.SQLTAGSERROR)) {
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


void BasicOptionItemsRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


