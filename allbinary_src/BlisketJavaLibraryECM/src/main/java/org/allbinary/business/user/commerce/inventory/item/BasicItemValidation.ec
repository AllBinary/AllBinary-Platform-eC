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
import "Validation"
import "LogUtil"
import "ItemInterface"
import "AbSqlData"
import "StringValidationUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Document"
import "Node"

public class BasicItemValidation : Validation
{
public:
   LogUtil logUtil;
   int MAXWEIGHT;
   int MAXPRICE;
   JObject itemInterface;

   void jfields_BasicItemValidation()
   {
    this.logUtil = LogUtil_getInstance();
    this.MAXWEIGHT = 14;
    this.MAXPRICE = 14;
   }
   BasicItemValidation jinit_BasicItemValidation_1(JObject itemInterface)
   {
      jinit_Validation_0();
      jfields_BasicItemValidation();
      {
        this.itemInterface = itemInterface;
      }
      return this;
   }
   virtual Boolean isValid()
   {
      JString jtemp1;
      JString jtemp2;
      JString jtemp3;
      JString jtemp4;
      JString jtemp5;
      JString jtemp6;
      JString jtemp7;
      JString jtemp8;
      JString jtemp9;
      JString jtemp10;
      JString jtemp11;
      JString jtemp12;
      JString jtemp13;
      JString jtemp14;
      JString jtemp15;
      JString jtemp16;
      JString jtemp17;
      JString jtemp18;
      JString jtemp19;
      JString jtemp20;
      JString jtemp21;
      JString jtemp22;
      Money jtemp23;
      JString jtemp24;
      JString jtemp25;
      JString jtemp26;
      JString jtemp27;
      JString jtemp28;
      JString jtemp29;
      JString jtemp30;
      JString jtemp31;
      JString jtemp32;
      JString jtemp33;
      JString jtemp34;
      JString jtemp35;
      LogConfigTypeFactory jtemp36;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            StringValidationUtil stringValidationUtil;
            jtemp1 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface));
            jtemp2 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)) == null || jtemp1.length() < 1 || jtemp2.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            stringValidationUtil = StringValidationUtil_getInstance();
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)))) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp3 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface));
            jtemp4 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)) == null || jtemp3.length() < 1 || jtemp4.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)))) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp5 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface));
            jtemp6 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)) == null || jtemp5.length() < 1 || jtemp6.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)))) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp7 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface));
            jtemp8 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)) == null || jtemp7.length() < 1 || jtemp8.length() > this.MAXWEIGHT) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)))) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp9 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getEnabled"))(this.itemInterface));
            jtemp10 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getEnabled"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getEnabled"))(this.itemInterface)) == null || jtemp9.length() < 1 || jtemp10.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp11 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNewOrUsed"))(this.itemInterface));
            jtemp12 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNewOrUsed"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNewOrUsed"))(this.itemInterface)) == null || jtemp11.length() < 1 || jtemp12.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp13 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSummary"))(this.itemInterface));
            jtemp14 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSummary"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSummary"))(this.itemInterface)) == null || jtemp13.length() < 1 || jtemp14.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp15 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDescription"))(this.itemInterface));
            jtemp16 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDescription"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDescription"))(this.itemInterface)) == null || jtemp15.length() < 1 || jtemp16.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp17 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getKeywords"))(this.itemInterface));
            jtemp18 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getKeywords"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getKeywords"))(this.itemInterface)) == null || jtemp17.length() < 1 || jtemp18.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp19 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface));
            jtemp20 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)) == null || jtemp19.length() < 1 || jtemp20.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp21 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getType"))(this.itemInterface));
            jtemp22 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getType"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getType"))(this.itemInterface)) == null || jtemp21.length() < 1 || jtemp22.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp23 = ((Money)((void * (*)(void *))JR_method(this.itemInterface, "getPrice"))(this.itemInterface));
            if (((Money)((void * (*)(void *))JR_method(this.itemInterface, "getPrice"))(this.itemInterface)) == null || !jtemp23.isValid()) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp24 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCustoms"))(this.itemInterface));
            jtemp25 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCustoms"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCustoms"))(this.itemInterface)) == null || jtemp24.length() < 1 || jtemp25.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp26 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface));
            jtemp27 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface)) == null || jtemp26.length() < 1 || jtemp27.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp28 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getGroups"))(this.itemInterface));
            jtemp29 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getGroups"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getGroups"))(this.itemInterface)) == null || jtemp28.length() < 1 || jtemp29.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp30 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getOptions"))(this.itemInterface));
            jtemp31 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getOptions"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getOptions"))(this.itemInterface)) == null || jtemp30.length() < 1 || jtemp31.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp32 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getPermissions"))(this.itemInterface));
            jtemp33 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getPermissions"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getPermissions"))(this.itemInterface)) == null || jtemp32.length() < 1 || jtemp33.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp34 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSpecials"))(this.itemInterface));
            jtemp35 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSpecials"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSpecials"))(this.itemInterface)) == null || jtemp34.length() < 1 || jtemp35.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp36 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp36.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to validate form"), this, this.commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString validationInfo()
   {
      JString jtemp37;
      JString jtemp38;
      JString jtemp39;
      JString jtemp40;
      JString jtemp41;
      JString jtemp42;
      JString jtemp43;
      JString jtemp44;
      JString jtemp45;
      JString jtemp46;
      JString jtemp47;
      JString jtemp48;
      JString jtemp49;
      JString jtemp50;
      JString jtemp51;
      JString jtemp52;
      JString jtemp53;
      JString jtemp54;
      JString jtemp55;
      JString jtemp56;
      JString jtemp57;
      JString jtemp58;
      Money jtemp59;
      JString jtemp60;
      JString jtemp61;
      JString jtemp62;
      JString jtemp63;
      JString jtemp64;
      JString jtemp65;
      JString jtemp66;
      JString jtemp67;
      JString jtemp68;
      JString jtemp69;
      JString jtemp70;
      JString jtemp71;
      LogConfigTypeFactory jtemp72;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            StringValidationUtil stringValidationUtil;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp37 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface));
            jtemp38 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)) == null || jtemp37.length() < 1 || jtemp38.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Id is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            stringValidationUtil = StringValidationUtil_getInstance();
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)))) {
                stringBuffer.append(JR_lit("Id is invalid. Must be > 0.<br />"));
            }
            jtemp39 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface));
            jtemp40 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)) == null || jtemp39.length() < 1 || jtemp40.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Number of items is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNumber"))(this.itemInterface)))) {
                stringBuffer.append(JR_lit("Number of items value is not a valid number.<br />"));
            }
            jtemp41 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface));
            jtemp42 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)) == null || jtemp41.length() < 1 || jtemp42.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Number in baskets is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getInBaskets"))(this.itemInterface)))) {
                stringBuffer.append(JR_lit("In Baskets value is not a valid number.<br />"));
            }
            jtemp43 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface));
            jtemp44 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)) == null || jtemp43.length() < 1 || jtemp44.length() > this.MAXWEIGHT) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Weight value is invalid. Must be < ")), JR_ofInt(this.MAXWEIGHT))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)) != null && !stringValidationUtil.isNumber(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getWeight"))(this.itemInterface)))) {
                stringBuffer.append(JR_lit("Weight value is not a valid number.<br />"));
            }
            jtemp45 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getEnabled"))(this.itemInterface));
            jtemp46 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getEnabled"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getEnabled"))(this.itemInterface)) == null || jtemp45.length() < 1 || jtemp46.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("For Sale value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXSTRING)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            jtemp47 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNewOrUsed"))(this.itemInterface));
            jtemp48 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNewOrUsed"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getNewOrUsed"))(this.itemInterface)) == null || jtemp47.length() < 1 || jtemp48.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("New Or Used value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXSTRING)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            jtemp49 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSummary"))(this.itemInterface));
            jtemp50 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSummary"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSummary"))(this.itemInterface)) == null || jtemp49.length() < 1 || jtemp50.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Summary value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXSTRING)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            jtemp51 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDescription"))(this.itemInterface));
            jtemp52 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDescription"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDescription"))(this.itemInterface)) == null || jtemp51.length() < 1 || jtemp52.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Description value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXBLOB)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            jtemp53 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getKeywords"))(this.itemInterface));
            jtemp54 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getKeywords"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getKeywords"))(this.itemInterface)) == null || jtemp53.length() < 1 || jtemp54.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Keywords value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXSTRING)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            jtemp55 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface));
            jtemp56 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)) == null || jtemp55.length() < 1 || jtemp56.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Category value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXSTRING)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            jtemp57 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getType"))(this.itemInterface));
            jtemp58 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getType"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getType"))(this.itemInterface)) == null || jtemp57.length() < 1 || jtemp58.length() > (AbSqlData_jclinit(), AbSqlData_MAXSTRING)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Type value is invalid. Must be < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXSTRING)))), JR_ofString(JR_lit(" and > 0 characters long.<br />"))));
            }
            jtemp59 = ((Money)((void * (*)(void *))JR_method(this.itemInterface, "getPrice"))(this.itemInterface));
            if (((Money)((void * (*)(void *))JR_method(this.itemInterface, "getPrice"))(this.itemInterface)) == null || !jtemp59.isValid()) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Price value is invalid. Must be < ")), JR_ofInt(this.MAXPRICE))), JR_ofString(JR_lit(" and > 0 in length.<br />"))));
            }
            jtemp60 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCustoms"))(this.itemInterface));
            jtemp61 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCustoms"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCustoms"))(this.itemInterface)) == null || jtemp60.length() < 1 || jtemp61.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Custom items value is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            jtemp62 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface));
            jtemp63 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getDownloads"))(this.itemInterface)) == null || jtemp62.length() < 1 || jtemp63.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Downloadable item value is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            jtemp64 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getGroups"))(this.itemInterface));
            jtemp65 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getGroups"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getGroups"))(this.itemInterface)) == null || jtemp64.length() < 1 || jtemp65.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Group item value is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            jtemp66 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getOptions"))(this.itemInterface));
            jtemp67 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getOptions"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getOptions"))(this.itemInterface)) == null || jtemp66.length() < 1 || jtemp67.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Option item value is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            jtemp68 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getPermissions"))(this.itemInterface));
            jtemp69 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getPermissions"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getPermissions"))(this.itemInterface)) == null || jtemp68.length() < 1 || jtemp69.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Permission item value is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            jtemp70 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSpecials"))(this.itemInterface));
            jtemp71 = ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSpecials"))(this.itemInterface));
            if (((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSpecials"))(this.itemInterface)) == null || jtemp70.length() < 1 || jtemp71.length() > (AbSqlData_jclinit(), AbSqlData_MAXNUM)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Special item value is invalid. Must be number < ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXNUM)))), JR_ofString(JR_lit(" and > 0 digits.<br />"))));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp72 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp72.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Validating Form");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
};


void BasicItemValidation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


