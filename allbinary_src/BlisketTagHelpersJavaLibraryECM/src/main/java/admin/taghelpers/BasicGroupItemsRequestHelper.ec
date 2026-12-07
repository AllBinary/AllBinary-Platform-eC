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
import "HashMap"
import "PageContext"
import "BasicGroupItemData"
import "EntryData"
import "StdUtil"
import "Calendar"
import "BasicArrayListD"
import "BasicArrayList"
import "BasicGroupItemsEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "CommonSeps"

public class BasicGroupItemsRequestHelper : ModifyTable
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   HttpServletRequest request;
   JString id;
   JString itemOne;
   JString itemTwo;
   JString itemThree;
   JString itemFour;
   JString itemFive;
   JString itemSix;
   JString itemSeven;
   JString itemEight;
   JString itemNine;
   JString itemTen;
   JString timeEntered;
   JString lastModified;

   void jfields_BasicGroupItemsRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }
   BasicGroupItemsRequestHelper jinit_BasicGroupItemsRequestHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_ModifyTable_0();
      jfields_BasicGroupItemsRequestHelper();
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
        this.id = this.request.getParameter(this.basicItemData.ID);
        this.itemOne = this.request.getParameter((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_ONE));
        this.itemTwo = this.request.getParameter((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_TWO));
        this.itemThree = this.request.getParameter((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_THREE));
        this.itemFour = this.request.getParameter((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_FOUR));
        this.itemFive = this.request.getParameter((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_FIVE));
        this.itemSix = this.request.getParameter((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_SIX));
        this.itemSeven = this.request.getParameter((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_SEVEN));
        this.itemEight = this.request.getParameter((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_EIGHT));
        this.itemNine = this.request.getParameter((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_NINE));
        this.itemTen = this.request.getParameter((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_TEN));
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
        values.put((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_ONE), this.itemOne);
        values.put((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_TWO), this.itemTwo);
        values.put((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_THREE), this.itemThree);
        values.put((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_FOUR), this.itemFour);
        values.put((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_FIVE), this.itemFive);
        values.put((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_SIX), this.itemSix);
        values.put((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_SEVEN), this.itemSeven);
        values.put((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_EIGHT), this.itemEight);
        values.put((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_NINE), this.itemNine);
        values.put((BasicGroupItemData_jclinit(), BasicGroupItemData_ITEM_TEN), this.itemTen);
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
      BasicGroupItemsEntity jtemp7;
      BasicGroupItemsEntityFactory jtemp8;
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
            JString success;
            calendar = Calendar_getInstance();
            jtemp6 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = JString_copy(jtemp6.toString());
            values = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            values.add(this.id);
            values.add(this.itemOne);
            values.add(this.itemTwo);
            values.add(this.itemThree);
            values.add(this.itemFour);
            values.add(this.itemFive);
            values.add(this.itemSix);
            values.add(this.itemSeven);
            values.add(this.itemEight);
            values.add(this.itemNine);
            values.add(this.itemTen);
            values.add(time);
            values.add(time);
            jtemp8 = BasicGroupItemsEntityFactory_getInstance();
            jtemp7 = jtemp8.getBasicGroupItemsEntityInstance();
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
      BasicGroupItemsEntity jtemp11;
      BasicGroupItemsEntityFactory jtemp12;
      LogConfigTypeFactory jtemp13;
      LogConfigTypeFactory jtemp14;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString success;
            jtemp12 = BasicGroupItemsEntityFactory_getInstance();
            jtemp11 = jtemp12.getBasicGroupItemsEntityInstance();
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
      BasicGroupItemsEntity jtemp15;
      BasicGroupItemsEntityFactory jtemp16;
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
            jtemp16 = BasicGroupItemsEntityFactory_getInstance();
            jtemp15 = jtemp16.getBasicGroupItemsEntityInstance();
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


void BasicGroupItemsRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


