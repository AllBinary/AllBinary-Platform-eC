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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "LogUtil"
import "CommonStrings"
import "GenericProfileActions"
import "GenericProfileActionJPanel"
import "JDialog"
import "JLabel"
import "JButton"
import "JTextField"
import "JScrollPane"
import "JList"
import "Dimension"
import "ActionListener"
import "ActionEvent"
import "GroupLayout"
import "LayoutStyle"
import "ListSelectionListener"
import "ListSelectionEvent"
import "DefaultListModelHelper"
import "GenericProfileAction"

public class GenericProfileActionsJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   GenericProfileActions genericProfileActions;
   GenericProfileActionJPanel genericProfileActionJPanel;
   JPanel blankGenericProfileActionJPanel;
   JButton deleteActionJButton;
   JList genericProfileActionsJList;
   JPanel genericProfileActionsJPanel;
   JScrollPane genericProfileActionsJScrollPane;
   JButton newActionJButton;
   JDialog newProfileActionJDialog;
   JLabel newProfileActionJLabel;
   JTextField newProfileActionJTextField;
   JButton okNewProfileActionJButton;
   JButton saveJButton;

   void jfields_GenericProfileActionsJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   GenericProfileActionsJPanel jinit_GenericProfileActionsJPanel_0()
   {
      jinit_JPanel_0();
      jfields_GenericProfileActionsJPanel();
      {
        this.initComponents();
      }
      return this;
   }
   void initComponents()
   {
        GroupLayout newProfileActionJDialogLayout;
        GroupLayout blankGenericProfileActionJPanelLayout;
        GroupLayout genericProfileActionsJPanelLayout;
        GroupLayout layout;
        this.newProfileActionJDialog = (JDialog { }).jinit_JDialog_0();
        this.newProfileActionJLabel = (JLabel { }).jinit_JLabel_0();
        this.okNewProfileActionJButton = (JButton { }).jinit_JButton_0();
        this.newProfileActionJTextField = (JTextField { }).jinit_JTextField_0();
        this.genericProfileActionsJPanel = (JPanel { }).jinit_JPanel_0();
        this.genericProfileActionsJScrollPane = (JScrollPane { }).jinit_JScrollPane_0();
        this.genericProfileActionsJList = (JList { }).jinit_JList_0();
        this.newActionJButton = (JButton { }).jinit_JButton_0();
        this.deleteActionJButton = (JButton { }).jinit_JButton_0();
        this.saveJButton = (JButton { }).jinit_JButton_0();
        this.blankGenericProfileActionJPanel = (JPanel { }).jinit_JPanel_0();
        this.newProfileActionJDialog.setMinimumSize((Dimension { }).jinit_Dimension_2(250, 150));
        this.newProfileActionJDialog.setResizable(false);
        this.newProfileActionJLabel.setText(JR_lit("New Action Name"));
        this.okNewProfileActionJButton.setText(JR_lit("Ok"));
        this.okNewProfileActionJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        newProfileActionJDialogLayout = (GroupLayout { }).jinit_GroupLayout_1(this.newProfileActionJDialog.getContentPane());
        
        this.newProfileActionJDialog.getContentPane().setLayout(newProfileActionJDialogLayout);
        
        
        
        
        
        
        
        
        
        
        
        
        newProfileActionJDialogLayout.setHorizontalGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(93, 93, 93).addComponent(this.okNewProfileActionJButton)).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(75, 75, 75).addComponent(this.newProfileActionJLabel)).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(29, 29, 29).addComponent(this.newProfileActionJTextField, GroupLayout_PREFERRED_SIZE, 178, GroupLayout_PREFERRED_SIZE))).addContainerGap(34, (Short_jclinit(), Short_MAX_VALUE))));
        
        
        
        
        
        
        
        
        newProfileActionJDialogLayout.setVerticalGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(GroupLayout_Alignment.TRAILING, newProfileActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.newProfileActionJLabel).addGap(21, 21, 21).addComponent(this.newProfileActionJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 20, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.okNewProfileActionJButton).addContainerGap()));
        this.genericProfileActionsJPanel.setPreferredSize((Dimension { }).jinit_Dimension_2(10000, 10000));
        this.genericProfileActionsJList.addListSelectionListener(null /* Java anonymous class of ListSelectionListener: not converted */);
        this.genericProfileActionsJScrollPane.setViewportView(this.genericProfileActionsJList);
        this.newActionJButton.setText(JR_lit("New"));
        this.newActionJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.deleteActionJButton.setText(JR_lit("Delete"));
        this.deleteActionJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.saveJButton.setText(JR_lit("Save"));
        this.saveJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.blankGenericProfileActionJPanel.setMinimumSize((Dimension { }).jinit_Dimension_2(500, 300));
        blankGenericProfileActionJPanelLayout = (GroupLayout { }).jinit_GroupLayout_1(this.blankGenericProfileActionJPanel);
        this.blankGenericProfileActionJPanel.setLayout(blankGenericProfileActionJPanelLayout);
        
        blankGenericProfileActionJPanelLayout.setHorizontalGroup(blankGenericProfileActionJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 500, (Short_jclinit(), Short_MAX_VALUE)));
        
        blankGenericProfileActionJPanelLayout.setVerticalGroup(blankGenericProfileActionJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 296, (Short_jclinit(), Short_MAX_VALUE)));
        genericProfileActionsJPanelLayout = (GroupLayout { }).jinit_GroupLayout_1(this.genericProfileActionsJPanel);
        this.genericProfileActionsJPanel.setLayout(genericProfileActionsJPanelLayout);
        
        
        
        
        
        
        
        
        
        
        
        genericProfileActionsJPanelLayout.setHorizontalGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addComponent(this.genericProfileActionsJScrollPane, GroupLayout_PREFERRED_SIZE, 95, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.blankGenericProfileActionJPanel, GroupLayout_DEFAULT_SIZE, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addComponent(this.newActionJButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.deleteActionJButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.saveJButton).addContainerGap()));
        
        
        
        
        
        
        
        
        
        
        genericProfileActionsJPanelLayout.setVerticalGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.newActionJButton).addComponent(this.deleteActionJButton).addComponent(this.saveJButton)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING, false).addComponent(this.blankGenericProfileActionJPanel, 0, 296, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.genericProfileActionsJScrollPane, GroupLayout_DEFAULT_SIZE, 296, (Short_jclinit(), Short_MAX_VALUE))).addContainerGap(GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.genericProfileActionsJPanel, GroupLayout_PREFERRED_SIZE, 596, GroupLayout_PREFERRED_SIZE).addContainerGap(GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.genericProfileActionsJPanel, GroupLayout_PREFERRED_SIZE, 336, GroupLayout_PREFERRED_SIZE));
   }
   virtual void setModel()
   {
      GenericProfileActions jtemp49;
        DefaultListModelHelper defaultListModelHelper;
        jtemp49 = this.getGenericProfileActions();
        defaultListModelHelper = jtemp49.getDefaultListModelHelper();
        
        if (defaultListModelHelper.getListModel().getSize() > 0) {
            this.genericProfileActionsJList.setModel(defaultListModelHelper.getListModel());
        }
   }
   void saveJButtonActionPerformed(ActionEvent evt)
   {
      GenericProfileActions jtemp51;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp51 = this.getGenericProfileActions();
            jtemp51.save();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("saveJButtonActionPerformed"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void updateProfileActionUI(JString profileActionNameString)
   {
      GenericProfileActions jtemp52;
      GenericProfileActionJPanel jtemp53;
      GenericProfileActionJPanel jtemp54;
        this.blankGenericProfileActionJPanel.removeAll();
        if (profileActionNameString != null) {
            GenericProfileAction genericProfileAction;
            GroupLayout layout;
            jtemp52 = this.getGenericProfileActions();
            genericProfileAction = jtemp52.getAction(profileActionNameString);
            this.setGenericProfileActionJPanel((GenericProfileActionJPanel { }).jinit_GenericProfileActionJPanel_0());
            jtemp53 = this.getGenericProfileActionJPanel();
            jtemp53.setGenericProfileAction(genericProfileAction);
            jtemp54 = this.getGenericProfileActionJPanel();
            jtemp54.updateProfileActionUI();
            layout = ((GroupLayout)(this.blankGenericProfileActionJPanel.getLayout()));
            
            
            layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 395, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.getGenericProfileActionJPanel(), GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE));
            
            
            layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 256, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.getGenericProfileActionJPanel(), GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE));
            this.logUtil.putF(JR_lit("Setting Configuration Profile Actions JPanel"), this, JR_lit("genericProfileActionsJListValueChanged"));
        }
   }
   void genericProfileActionsJListValueChanged(ListSelectionEvent evt)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString profileActionNameString;
            profileActionNameString = ((JString)(this.genericProfileActionsJList.getSelectedValue()));
            this.updateProfileActionUI(profileActionNameString);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("genericProfileActionsJListValueChanged"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void okNewProfileActionJButtonActionPerformed(ActionEvent evt)
   {
      GenericProfileActions jtemp59;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString newActionName;
            newActionName = this.newProfileActionJTextField.getText();
            jtemp59 = this.getGenericProfileActions();
            jtemp59.add(newActionName);
            this.setModel();
            this.genericProfileActionsJList.setSelectedValue(newActionName, true);
            this.newProfileActionJDialog.setVisible(false);
            this.updateProfileActionUI(newActionName);
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("okNewProfileActionJButtonActionPerformed"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void deleteActionJButtonActionPerformed(ActionEvent evt)
   {
      GenericProfileActions jtemp60;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JObject * anyType;
            anyType = this.genericProfileActionsJList.getSelectedValues();
            { int index; for (index = 0; index < JR_len(anyType); index++) {
                JString nextSelectedValueString;
                nextSelectedValueString = ((JString)(anyType[index]));
                jtemp60 = this.getGenericProfileActions();
                jtemp60.remove(nextSelectedValueString);
            } }
            this.selectFirstElement();
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("deleteActionJButtonActionPerformed"), e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void selectFirstElement()
   {
        this.setModel();
        
        if (this.genericProfileActionsJList.getModel().getSize() > 0) {
            
            this.genericProfileActionsJList.setSelectedValue(this.genericProfileActionsJList.getModel().getElementAt(0), true);
            
            this.updateProfileActionUI(((JString)(this.genericProfileActionsJList.getModel().getElementAt(0))));
        } else {
            this.blankGenericProfileActionJPanel.removeAll();
            this.blankGenericProfileActionJPanel.repaint();
        }
   }
   virtual GenericProfileActionJPanel getGenericProfileActionJPanel()
   {
        return this.genericProfileActionJPanel;
   }
   virtual void setGenericProfileActionJPanel(GenericProfileActionJPanel genericProfileActionJPanel)
   {
        this.genericProfileActionJPanel = genericProfileActionJPanel;
   }
   virtual GenericProfileActions getGenericProfileActions()
   {
        return this.genericProfileActions;
   }
   virtual void setGenericProfileActions(GenericProfileActions genericProfileActions)
   {
        this.genericProfileActions = genericProfileActions;
   }
   void newActionJButtonActionPerformed(ActionEvent evt)
   {
        this.newProfileActionJDialog.setVisible(true);
   }
};


void GenericProfileActionsJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


