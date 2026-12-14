-- Total amount paid on an invoice, separate from the advance.
--
--   advance_paid - the deposit that held the date (unchanged).
--   amount_paid  - everything received so far, advance included.
--
-- The credit against the total is greatest(advance_paid, amount_paid), never the
-- sum: amount_paid already contains the advance, so adding them would count the
-- deposit twice. Existing rows default to 0 and behave exactly as before.
alter table public.invoices
  add column if not exists amount_paid numeric not null default 0;

alter table public.invoices drop constraint if exists invoices_amount_paid_chk;
alter table public.invoices
  add constraint invoices_amount_paid_chk check (amount_paid >= 0);

create or replace function public.get_invoice_by_token(p_token uuid)
returns json
language sql
security definer
set search_path = public
as $$
  select json_build_object(
    'number',         i.number,
    'client_name',    i.client_name,
    'client_email',   i.client_email,
    'client_address', i.client_address,
    'issue_date',     i.issue_date,
    'due_date',       i.due_date,
    'tax_rate',       i.tax_rate,
    'advance_paid',   i.advance_paid,
    'amount_paid',    i.amount_paid,
    'notes',          i.notes,
    'has_agreement',  i.client_id is not null,
    'items', coalesce((
      select json_agg(json_build_object(
               'description', it.description,
               'qty',         it.qty,
               'unit_price',  it.unit_price
             ) order by it.sort)
      from public.invoice_items it
      where it.invoice_id = i.id
    ), '[]'::json)
  )
  from public.invoices i
  where i.public_token = p_token;
$$;

grant execute on function public.get_invoice_by_token(uuid) to anon, authenticated;
