class LoansController < ApplicationController
  before_action :set_loan, only: %i[ show edit update destroy ]

  # GET /loans or /loans.json
  def index
    @loans = Loan.all
  end

  # GET /loans/1 or /loans/1.json
  def show
  end

  # GET /loans/new
  def new
    @loan = Loan.new
  end

  # GET /loans/1/edit
  def edit
  end

  def create
    person = Person.find_by(name: params[:loan][:person_name])
    book   = Book.find_by(title: params[:loan][:book_title])

    if person.nil? || book.nil?
      flash[:alert] = "Pessoa ou Livro não encontrados no sistema."
      redirect_to new_loan_path and return
    end

    @loan = Loan.new(person: person, book: book)

    if @loan.save
      redirect_to loans_path, notice: "Empréstimo criado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    person = Person.find_by(name: params[:loan][:person_name])
    book   = Book.find_by(title: params[:loan][:book_title])

    if person.nil? || book.nil?
      flash[:alert] = "Pessoa ou Livro não encontrados no sistema."
      redirect_to edit_loan_path(@loan) and return
    end

    if @loan.update(person: person, book: book)
      redirect_to loans_path, notice: "Empréstimo atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end



  # DELETE /loans/1 or /loans/1.json
  def destroy
    @loan.destroy!

    respond_to do |format|
      format.html { redirect_to loans_path, notice: "Loan was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_loan
      @loan = Loan.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def loan_params
      params.expect(loan: [ :person_id, :book_id ])
    end
end
