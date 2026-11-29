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
// package org.allbinary.globals
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class GLOBALS2 : JObject
{
public:

   GLOBALS2 jinit_GLOBALS2_0()
   {
      jinit_JObject_0();
      return this;
   }
};

JString GLOBALS2_GETCURRENTLOCATION;
JString GLOBALS2_GETCURRENTHOMELOCATION;
JString GLOBALS2_GENERATEALLSTORES;
JString GLOBALS2_LICENSEAGREEMENT;
JString GLOBALS2_CREATEDATABASES;
JString GLOBALS2_VIEWNAME;
JString GLOBALS2_SETSHIPPINGTYPE;
JString GLOBALS2_VIEWSUMMARY;
JString GLOBALS2_SET;
JString GLOBALS2_SELECT;
JString GLOBALS2_SELECTNEW;
JString GLOBALS2_SELECTEXISTING;
JString GLOBALS2_PROCESS;
JString GLOBALS2_LOGINSUCCESS;
JString GLOBALS2_LOGINFAILED;
JString GLOBALS2_NONE;
JString GLOBALS2_TOP;
JString GLOBALS2_LEFT;
JString GLOBALS2_RIGHT;
JString GLOBALS2_BACK;
JString GLOBALS2_BOTTOM;
JString GLOBALS2_FRONT;
JString GLOBALS2_AUTHORIZE;
JString GLOBALS2_AUTHORIZEANDEVALBODY;
JString GLOBALS2_AUTHORIZEANDEVALBODYONERROR;
JString GLOBALS2_AUTHORIZEORDEREVALBODYONERROR;
JString GLOBALS2_AUTHORIZEFORMEVALBODYONERROR;
JString GLOBALS2_AUTHORIZEORDERANDSKIPBODY;
JString GLOBALS2_AUTHORIZEORDERANDEVALBODY;
JString GLOBALS2_EDITPRICING;
JString GLOBALS2_UPDATEPRICING;
JString GLOBALS2_SETPAYMENTMETHOD;
JString GLOBALS2_BACKUP;
JString GLOBALS2_RESTORE;
JString GLOBALS2_SUMMARY;
JString GLOBALS2_DESCRIPTION;
JString GLOBALS2_IMG;
JString GLOBALS2_HREF;
JString GLOBALS2_KEYWORD;
JString GLOBALS2_TYPE;
JString GLOBALS2_DATA;
JString GLOBALS2_NUM;
JString GLOBALS2_PRICE;
JString GLOBALS2_REGISTER;
JString GLOBALS2_CHECKOUT;
JString GLOBALS2_ADMINCOMMAND;
JString GLOBALS2_PROCESSBODYIFNOTAUTHENTICATED;
JString GLOBALS2_PROCESSBODYIFAUTHENTICATED;
JString GLOBALS2_PROCESSTRANSACTION;
JString GLOBALS2_NEWPASSWORD;
JString GLOBALS2_CHANGEPASSWORD;
JString GLOBALS2_JDBCDRIVER;
JString GLOBALS2_WEBAPPPATH;
JString GLOBALS2_AMOUNTVALUE;
JString GLOBALS2_GETORDERIDFROMSESSION;
JString GLOBALS2_SETUPPAYMENTMETHODS;
JString GLOBALS2_CANCELSTOREFRONT;
JString GLOBALS2_ADJUST;
JString GLOBALS2_ISASUBSET;
JString GLOBALS2_NOTASUBSET;
JString GLOBALS2_GENERATE;
JString GLOBALS2_VIEW;
JString GLOBALS2_EDIT;
JString GLOBALS2_NEW;
JString GLOBALS2_SEARCH;

void GLOBALS2_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GLOBALS2_GETCURRENTLOCATION = JR_lit("Get Current Location");
   
   GLOBALS2_GETCURRENTHOMELOCATION = JR_lit("Get Current Home Location");
   
   GLOBALS2_GENERATEALLSTORES = JR_lit("Generate All Stores");
   
   GLOBALS2_LICENSEAGREEMENT = JR_lit("License Agreement");
   
   GLOBALS2_CREATEDATABASES = JR_lit("Create Databases");
   
   GLOBALS2_VIEWNAME = JR_lit("VIEW_NAME");
   
   GLOBALS2_SETSHIPPINGTYPE = JR_lit("Set Shipping Type");
   
   GLOBALS2_VIEWSUMMARY = JR_lit("View Summary");
   
   GLOBALS2_SET = JR_lit("Set");
   
   GLOBALS2_SELECT = JR_lit("Select");
   
   GLOBALS2_SELECTNEW = JR_lit("Select New");
   
   GLOBALS2_SELECTEXISTING = JR_lit("Select Existing");
   
   GLOBALS2_PROCESS = JR_lit("Process");
   
   GLOBALS2_LOGINSUCCESS = JR_lit("Login Successful");
   
   GLOBALS2_LOGINFAILED = JR_lit("Login Failed");
   
   GLOBALS2_NONE = JR_lit("None");
   
   GLOBALS2_TOP = JR_lit("Top");
   
   GLOBALS2_LEFT = JR_lit("Left");
   
   GLOBALS2_RIGHT = JR_lit("Right");
   
   GLOBALS2_BACK = JR_lit("Back");
   
   GLOBALS2_BOTTOM = JR_lit("Bottom");
   
   GLOBALS2_FRONT = JR_lit("Front");
   
   GLOBALS2_AUTHORIZE = JR_lit("Authorize");
   
   GLOBALS2_AUTHORIZEANDEVALBODY = JR_lit("Authorize AND EVAL BODY");
   
   GLOBALS2_AUTHORIZEANDEVALBODYONERROR = JR_lit("Authorize AND EVAL BODY On Error");
   
   GLOBALS2_AUTHORIZEORDEREVALBODYONERROR = JR_lit("Authorize Order Eval On Error");
   
   GLOBALS2_AUTHORIZEFORMEVALBODYONERROR = JR_lit("Authorize Form Eval On Error");
   
   GLOBALS2_AUTHORIZEORDERANDSKIPBODY = JR_lit("Authorize Order Skip");
   
   GLOBALS2_AUTHORIZEORDERANDEVALBODY = JR_lit("Authorize Order Eval");
   
   GLOBALS2_EDITPRICING = JR_lit("Edit Pricing");
   
   GLOBALS2_UPDATEPRICING = JR_lit("Update Pricing");
   
   GLOBALS2_SETPAYMENTMETHOD = JR_lit("Set Payment Method");
   
   GLOBALS2_BACKUP = JR_lit("Backup");
   
   GLOBALS2_RESTORE = JR_lit("Restore");
   
   GLOBALS2_SUMMARY = JR_lit("Summary");
   
   GLOBALS2_DESCRIPTION = JR_lit("Description");
   
   GLOBALS2_IMG = JR_lit("img");
   
   GLOBALS2_HREF = JR_lit("href");
   
   GLOBALS2_KEYWORD = JR_lit("keyword");
   
   GLOBALS2_TYPE = JR_lit("TYPE");
   
   GLOBALS2_DATA = JR_lit("DATA");
   
   GLOBALS2_NUM = JR_lit("NUM");
   
   GLOBALS2_PRICE = JR_lit("PRICE");
   
   GLOBALS2_REGISTER = JR_lit("Register");
   
   GLOBALS2_CHECKOUT = JR_lit("Checkout");
   
   GLOBALS2_ADMINCOMMAND = JR_lit("AdminCommand");
   
   GLOBALS2_PROCESSBODYIFNOTAUTHENTICATED = JR_lit("Not Authenticated");
   
   GLOBALS2_PROCESSBODYIFAUTHENTICATED = JR_lit("Authenticated");
   
   GLOBALS2_PROCESSTRANSACTION = JR_lit("Process Transaction");
   
   GLOBALS2_NEWPASSWORD = JR_lit("New Password");
   
   GLOBALS2_CHANGEPASSWORD = JR_lit("Change Password");
   
   GLOBALS2_JDBCDRIVER = JR_lit("Jdbc Driver");
   
   GLOBALS2_WEBAPPPATH = JR_lit("Webapp Path");
   
   GLOBALS2_AMOUNTVALUE = JR_lit("Amount Value");
   
   GLOBALS2_GETORDERIDFROMSESSION = JR_lit("Get Order Id From Session");
   
   GLOBALS2_SETUPPAYMENTMETHODS = JR_lit("Setup Payment Methods");
   
   GLOBALS2_CANCELSTOREFRONT = JR_lit("Cancel Store Front");
   
   GLOBALS2_ADJUST = JR_lit("Adjust");
   
   GLOBALS2_ISASUBSET = JR_lit("Is a Subset");
   
   GLOBALS2_NOTASUBSET = JR_lit("Not a Subset");
   
   GLOBALS2_GENERATE = JR_lit("Generate");
   
   GLOBALS2_VIEW = JR_lit("View");
   
   GLOBALS2_EDIT = JR_lit("Edit");
   
   GLOBALS2_NEW = JR_lit("New");
   
   GLOBALS2_SEARCH = JR_lit("Search");
}


