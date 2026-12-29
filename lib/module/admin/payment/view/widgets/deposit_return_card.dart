import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/enum/lease_move_out_status.dart';
import 'package:naseem/core/widgets/status_tag.dart';
import 'package:naseem/module/admin/lease/model/lease_move_out.dart';
import 'package:naseem/module/admin/payment/model/deposit_return_record.dart';

class DepositReturnCard extends StatelessWidget {
  const DepositReturnCard({
    super.key,
    required this.record,
    this.onTap,
  });

  final DepositReturnRecord record;
  final VoidCallback? onTap;

  Color _statusColor(DepositRefundStatus status) {
    switch (status) {
      case DepositRefundStatus.pending:
        return Colors.orange;
      case DepositRefundStatus.approved:
        return Colors.blue;
      case DepositRefundStatus.processed:
        return Colors.green;
    }
  }

  String _fmtAmount(double amount) =>
      'AED ${NumberFormat('#,##0.##').format(amount)}';

  @override
  Widget build(BuildContext context) {
    final mo = record.moveOut;
    final secondaryColor = context.secondary.withValues(alpha: 0.75);
    final refundable = mo.computedRefundable;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(top: 8, bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: context.surface, width: 1.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    '${record.leaseNumber} · Deposit Return',
                    style: context.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.primary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                StatusTag(
                  status: mo.refundStatus.label,
                  color: _statusColor(mo.refundStatus),
                ),
              ],
            ),

            Text(
              '${record.residentName} · ${record.unitName} (${record.communityName})',
              style: context.bodyMedium?.copyWith(color: context.secondary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Deposit: ${_fmtAmount(mo.securityDepositAmount)}',
                  style: context.bodySmall?.copyWith(color: secondaryColor),
                ),
                Text(
                  'Deductions: ${_fmtAmount(mo.deductionsAmount + mo.outstandingDuesAmount)}',
                  style: context.bodySmall?.copyWith(color: secondaryColor),
                ),
              ],
            ),

            Text(
              refundable >= 0
                  ? 'Refundable: ${_fmtAmount(refundable)}'
                  : 'Balance Due: ${_fmtAmount(refundable.abs())}',
              style: context.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: refundable < 0 ? context.error : context.primary,
              ),
            ),

            if (mo.isInspectionCompleted)
              Text(
                'Inspection: Damage ${mo.damageFound ? 'Found' : 'None'} · Keys ${mo.allKeysAndAccessItemsReturned ? 'Returned' : 'Pending'}',
                style: context.bodySmall?.copyWith(color: secondaryColor),
              )
            else
              Text(
                'Move-out inspection pending',
                style: context.bodySmall?.copyWith(color: Colors.orange),
              ),

            if (mo.refundReference?.trim().isNotEmpty == true)
              Text(
                'Ref: ${mo.refundReference!.trim()}',
                style: context.bodySmall?.copyWith(color: secondaryColor),
              ),
          ],
        ),
      ),
    );
  }
}
